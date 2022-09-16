From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Fri, 16 Sep 2022 18:07:10 +0000
Message-ID: <191532.rc973275934@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.6505d75bd1aa@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.6505d75bd1aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973275934
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jstyleson/default.nix b/pkgs/development/python-modules/jstyleson/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "linjackson78";
> +    repo = "jstyleson";
> +    rev = "8c47cc9e665b3b1744cccfaa7a650de5f3c575dd";
> +    sha256 = "sha256-KvbIEtOxk1ONSwfa81vIfBbBBRBNrnZZLJwkAQ+u4mQ=";
> +  };
> +
> +  # FIXME: can't find the test module

Oops.
