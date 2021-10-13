From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpnpass: init at 0.1
Date: Wed, 13 Oct 2021 08:43:50 +0000
Message-ID: <141468.rc727836418@nixpkgs.nixlore.dev>
In-Reply-To: <141468.patch.e0968c03d709@nixpkgs.nixlore.dev>
References: <141468@nixpkgs.nixlore.dev> <141468.patch.e0968c03d709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141468#discussion_r727836418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/alpnpass/default.nix b/pkgs/applications/networking/alpnpass/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "VerSprite";
> +    repo = "alpnpass";
> +    rev = "aaabd930b1af4da56d97e87724fdba3a86ef1e43";
> +    hash = "sha256-LGt0KSEU1IlkQcD1J1u0EWMeXdl6mYoFG3HFUqyoOKY=";
> +  };
> +  vendorSha256 = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";
> +  meta = with lib; {

```suggestion
  };

  vendorSha256 = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";

  meta = with lib; {
```
