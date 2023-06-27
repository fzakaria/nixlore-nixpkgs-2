From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ra-multiplex: init at 0.2.2
Date: Tue, 27 Jun 2023 04:15:37 +0000
Message-ID: <239157.rc1243119662@nixpkgs.nixlore.dev>
In-Reply-To: <239157.patch.36625c84a76a@nixpkgs.nixlore.dev>
References: <239157@nixpkgs.nixlore.dev> <239157.patch.36625c84a76a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239157#discussion_r1243119662
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/ra-multiplex/default.nix b/pkgs/development/tools/rust/ra-multiplex/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pr2502";
> +    repo = "ra-multiplex";
> +    rev = "dcb5f83890cb91016b0a1590cc1b732606bb6ec1";
> +    sha256 = "sha256-Hf4Gj9eXEP4gXiqNV4Jq0oiGLX3DtDF9At1feEZ+bUE=";
> +  };
> +
> +  # We make two extra scripts:

Where are these scripts from? They do not seem to be required, and are not mentioned upstream. If they are just to make *YOU* easier to use, they should go to your personal profile.
