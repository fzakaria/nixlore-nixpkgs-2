From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Sat, 18 Sep 2021 20:16:08 +0000
Message-ID: <126289.c922367686@nixpkgs.nixlore.dev>
In-Reply-To: <126289@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#issuecomment-922367686
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this update error start netdata service:
```
Checking that Nix store paths of all wrapped programs exist... FAIL
The path /nix/store/r0jjm4gc5rsi82fyvv8nfzljbizgg1ba-netdata-1.31.0/libexec/netdata/plugins.d/freeipmi.plugin.org does not exist!
Please, check the value of `security.wrappers."freeipmi.plugin".source`.

trying https://github.com/openSUSE/catatonit/archive/v0.1.6.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   126  100   126    0     0    414      0 --:--:-- --:--:-- --:--:--   413
100 21546    0 21546    0     0  30888      0 --:--:-- --:--:-- --:--:-- 30888
unpacking source archive /build/v0.1.6.tar.gz

builder for '/nix/store/fk0bn549zi8bbkq0z2kzq89csa45dmnm-ensure-all-wrappers-paths-exist.drv' failed with exit code 1

```
