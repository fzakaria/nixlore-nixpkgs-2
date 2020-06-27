From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper: init at 2.0.1
Date: Sat, 27 Jun 2020 14:43:49 +0000
Message-ID: <91647.rc446533525@nixpkgs.nixlore.dev>
In-Reply-To: <91647.patch.313959727797@nixpkgs.nixlore.dev>
References: <91647@nixpkgs.nixlore.dev> <91647.patch.313959727797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91647#discussion_r446533525
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/whisper/default.nix b/pkgs/applications/science/biology/whisper/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    owner = "refresh-bio";
> +    repo = "Whisper";
> +    rev = "v2.0";
> +    sha256 = "100p2pqhli123wnqkxrvjcwnmlvcp1rk63whh121jannnw81rh2m";
> +  };
> +
> +  patches = [ (fetchurl {
> +    url = "https://github.com/refresh-bio/Whisper/commit/9ad77e7de68d91d9427cfbe6211e83cea89206ab.patch";

Can we ask repository owners to bump a minor version instead?
