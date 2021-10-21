From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] geek-life: init at 0.1.2
Date: Thu, 21 Oct 2021 11:38:13 +0000
Message-ID: <142438.rc733587780@nixpkgs.nixlore.dev>
In-Reply-To: <142438.patch.11064e51076c@nixpkgs.nixlore.dev>
References: <142438@nixpkgs.nixlore.dev> <142438.patch.11064e51076c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142438#discussion_r733587780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/geek-life/default.nix b/pkgs/applications/misc/geek-life/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +buildGoModule rec{
> +  pname = "geek-life";
> +  version = "0.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "ajaxray";
> +    repo = "geek-life";
> +    rev = "0.1.2";

```suggestion
    rev = version;
```
