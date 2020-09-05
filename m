From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Sat, 05 Sep 2020 22:30:50 +0000
Message-ID: <95412.c687671190@nixpkgs.nixlore.dev>
In-Reply-To: <95412@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#issuecomment-687671190
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting some 404's 
```
trying https://gitlab.com/api/v4/projects/vala-panel-project%2Fvala-panel-appmenu/repository/archive.tar.gz?sha=$version
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/6w8y87r4qadg4hd9m4yd12vdccb2p9q1-python3.8-Pygments-2.6.1' from 'https://cache.nixos.org'...

trying https://gitlab.com/vala-panel-project/vala-panel-appmenu/commit/7bc0ae409f8878dfe81b913564e20296b9593407.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 
error: cannot download source from any mirror
error: --- Error --- nix-daemon
builder for '/nix/store/gr53w9n0sk6ac22ryaf682k17rlr6x5a-source.drv' failed with exit code 1; last 7 log lines:
  
  trying https://gitlab.com/api/v4/projects/vala-panel-project%2Fvala-panel-appmenu/repository/archive.tar.gz?sha=$version
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 
  error: cannot download source from any mirror
error: --- Error --------------------------------------------------------------------------------------------------------------------------------------------------- nix-build
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/pdf4n8j02jfw1s0qvq7cvc7g1cq3vwx4-appmenu-gtk-module-0.7.3.2.drv' failed to build

```
