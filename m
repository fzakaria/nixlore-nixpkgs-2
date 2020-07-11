From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbenv: init at 1.1.2
Date: Sat, 11 Jul 2020 13:13:57 +0000
Message-ID: <89433.rc453193885@nixpkgs.nixlore.dev>
In-Reply-To: <89433.patch.5d1f37f65d85@nixpkgs.nixlore.dev>
References: <89433@nixpkgs.nixlore.dev> <89433.patch.5d1f37f65d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89433#discussion_r453193885
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/rbenv/default.nix b/pkgs/development/ruby-modules/rbenv/default.nix
> @@ -0,0 +1,42 @@
> +{stdenv, fetchFromGitHub, bash}:
> +stdenv.mkDerivation {
> +  name = "rbenv";
> +  
> +  # fetchFromGitHub is a build support function that fetches a GitHub
> +  # repository and extracts into a directory; so we can use it
> +  # fetchFromGithub is actually a derivation itself :)

Better rely on nixpkgs documentation rather than duplicating it here:

```suggestion
```
