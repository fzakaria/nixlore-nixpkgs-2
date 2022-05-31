From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunpaper: init at unstable-2022-04-01
Date: Tue, 31 May 2022 12:12:41 +0000
Message-ID: <174156.rc885559613@nixpkgs.nixlore.dev>
In-Reply-To: <174156.patch.5b898eb8dead@nixpkgs.nixlore.dev>
References: <174156@nixpkgs.nixlore.dev> <174156.patch.5b898eb8dead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174156#discussion_r885559613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/sunpaper/default.nix b/pkgs/tools/X11/sunpaper/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "hexive";
> +    repo = "sunpaper";
> +    rev = "8d518dfddb5e80215ef3b884ff009df1d4bb74c2";
> +    sha256 = "sCG7igD2ZwfHoRpR3Kw7dAded4hG2RbMLR/9nH+nZh8=";
> +  };
> +
> +  buildInputs = with pkgs; [

```suggestion
  buildInputs = [
```
