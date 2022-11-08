From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lls: init at 0.1.0
Date: Tue, 08 Nov 2022 20:37:18 +0000
Message-ID: <200214.rc1017089960@nixpkgs.nixlore.dev>
In-Reply-To: <200214.rc1016827554@nixpkgs.nixlore.dev>
References: <200214@nixpkgs.nixlore.dev> <200214.rc1016827554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200214#discussion_r1017089960
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/lls/default.nix b/pkgs/applications/networking/lls/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  pname = "lls";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jcaesar";
> +    repo = "lls";
> +    rev = "badb937f8c35c2dccc2ae259608cfb606a837f3e";
> +    hash = "sha256-Aq0MGhzSoJCkM0Wt/r5JSOz96LyRSgSryD7+m4aFZEA=";

looks like we can use `fetchCrate` here: https://crates.io/crates/lls
