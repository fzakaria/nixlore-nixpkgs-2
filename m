From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ea: init at 0.2.1
Date: Tue, 13 Dec 2022 16:22:56 +0000
Message-ID: <204816.rc1047397096@nixpkgs.nixlore.dev>
In-Reply-To: <204816.patch.df3f4683c540@nixpkgs.nixlore.dev>
References: <204816@nixpkgs.nixlore.dev> <204816.patch.df3f4683c540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204816#discussion_r1047397096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ea/default.nix b/pkgs/tools/misc/ea/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = version;
> +    sha256 = "VXSSe5d7VO3LfjumzN9a7rrKRedOtOzTdLVQWgV1ED8=";
> +  };
> +
> +  cargoSha256 = "sha256-QNj24qKZFqG4QXG6rIFV2Y/BNPTXt7HaX7smsJRrdzg=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +  buildInputs = lib.lists.optionals stdenv.isDarwin [

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [
```
