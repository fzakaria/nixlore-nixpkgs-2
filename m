From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpnpass: init at 0.1
Date: Wed, 13 Oct 2021 09:14:18 +0000
Message-ID: <141468.rc727862671@nixpkgs.nixlore.dev>
In-Reply-To: <141468.rc727836654@nixpkgs.nixlore.dev>
References: <141468@nixpkgs.nixlore.dev> <141468.rc727836654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141468#discussion_r727862671
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/alpnpass/default.nix b/pkgs/applications/networking/alpnpass/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildGoModule {
> +  pname = "alpnpass";
> +  version = "2021-08-09";
> +  src = fetchFromGitHub {
> +    owner = "VerSprite";
> +    repo = "alpnpass";
> +    rev = "aaabd930b1af4da56d97e87724fdba3a86ef1e43";
> +    hash = "sha256-LGt0KSEU1IlkQcD1J1u0EWMeXdl6mYoFG3HFUqyoOKY=";

I had the impression we were moving from `sha256` to `hash` (e.g. 0de0287bff3f4caa140760bfcf8580a0691af59e), though I must admit I'm not sure about the background of that change.

The nixpkgs manual uses both, so it doesn't appear to signal a preference. Why do you prefer `sha256`?
