From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 06 Jan 2021 21:07:10 +0000
Message-ID: <108562.rc552961528@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc552651642@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc552651642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r552961528
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/mk-octave-derivation.nix b/pkgs/development/interpreters/octave/mk-octave-derivation.nix
> @@ -0,0 +1,69 @@
> [...]
> +    src = src;
> +
> +    OCTAVE_HISTFILE = "/dev/null";
> +
> +    dontUnpack = true;
> +
> +    nativeBuildInputs = [
> +      octave

I am not quite sure what you are referring to with this snippet here. What warrants a comment? What about python?
