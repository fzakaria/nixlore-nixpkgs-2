From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pawn: init at 4.0.5749
Date: Thu, 05 Nov 2020 23:57:16 +0000
Message-ID: <100531.rc518442241@nixpkgs.nixlore.dev>
In-Reply-To: <100531.patch.e166eb60cd86@nixpkgs.nixlore.dev>
References: <100531@nixpkgs.nixlore.dev> <100531.patch.e166eb60cd86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100531#discussion_r518442241
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/pawn/default.nix b/pkgs/development/compilers/pawn/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    homepage = https://www.compuphase.com/pawn/pawn.htm;
> +    changelog = https://www.compuphase.com/pawn/pawnhistory.htm;
> +    license = [
> +      licenses.asl20
> +      {
> +        fullName = "An exception clause to explicitly permit static linking of the library to commercial application";
> +        url = "https://www.compuphase.com/pawn/pawn.htm#APACHE_EXCEPTION";
> +      }

@alyssais, how should this be represented?
