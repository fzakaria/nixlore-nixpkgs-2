From: "zmitchell" <zmitchell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Fri, 25 Aug 2023 23:56:57 +0000
Message-ID: <250885.rc1306234554@nixpkgs.nixlore.dev>
In-Reply-To: <250885.patch.271eb0299503@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.patch.271eb0299503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1306234554
X-GitHub-Login: zmitchell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/main.rs b/pkgs/test/nixpkgs-check-by-name/src/main.rs
> @@ -0,0 +1,112 @@
> [...]
> +        Err(e) => {
> +            eprintln!("{} {:#}", "I/O error: ".yellow(), e);
> +            ExitCode::from(2)
> +        }
> +    }
> +}
> +
> +pub fn check_nixpkgs<W: io::Write>(

This could use a docstring explaining  the purpose of the `extra_nix_path` parameter and how to interpret the boolean return value.
