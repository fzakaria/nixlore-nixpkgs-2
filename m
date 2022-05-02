From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gof5: init at 0.1.4
Date: Mon, 02 May 2022 22:12:08 +0000
Message-ID: <169422.rc863226266@nixpkgs.nixlore.dev>
In-Reply-To: <169422.patch.9dba3bd02551@nixpkgs.nixlore.dev>
References: <169422@nixpkgs.nixlore.dev> <169422.patch.9dba3bd02551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169422#discussion_r863226266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gof5/default.nix b/pkgs/tools/networking/gof5/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  # The tests are broken and apparently you need to uncomment some lines in the
> +  # code in order for it to work.
> +  # See: https://github.com/kayrus/gof5/blob/674485bdf5a0eb2ab57879a32a2cb4bab8d5d44c/pkg/client/http.go#L172-L174
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Open Source F5 BIG-IP VPN client for Linux, MacOS, FreeBSD and Windows";

```suggestion
    description = "Open Source F5 BIG-IP VPN client";
```
