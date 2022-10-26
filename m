From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypolicyd-spf 2.0.2 -> spf-engine 2.9.3
Date: Wed, 26 Oct 2022 23:10:02 +0000
Message-ID: <195197.rc1006261873@nixpkgs.nixlore.dev>
In-Reply-To: <195197.patch.3d8ffea12c29@nixpkgs.nixlore.dev>
References: <195197@nixpkgs.nixlore.dev> <195197.patch.3d8ffea12c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195197#discussion_r1006261873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/spf-engine/default.nix b/pkgs/servers/mail/spf-engine/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  propagatedBuildInputs = [ pyspf dnspython authres pymilter ];
> +
> +  preBuild = ''
> +    substituteInPlace setup.py --replace "'/etc'" "'$out/etc'"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://launchpad.net/${pname}/";

```suggestion
    homepage = "https://launchpad.net/spf-engine/";
```
