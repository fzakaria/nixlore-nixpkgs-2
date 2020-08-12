From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replacement: init at 0.4.4
Date: Wed, 12 Aug 2020 19:58:48 +0000
Message-ID: <95210.rc469505821@nixpkgs.nixlore.dev>
In-Reply-To: <95210.patch.32c27ddf5c62@nixpkgs.nixlore.dev>
References: <95210@nixpkgs.nixlore.dev> <95210.patch.32c27ddf5c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95210#discussion_r469505821
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/replacement/default.nix b/pkgs/development/tools/misc/replacement/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "siriobalmelli";
> +    repo = "replacement";
> +    rev = "v${version}";
> +    sha256 = "0j4lvn3rx1kqvxcsd8nhc2lgk48jyyl7qffhlkvakhy60f9lymj3";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  propagatedBuildInputs = with python3.pkgs; [
```
