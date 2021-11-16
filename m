From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] time-ghc-modules: init at 1.0.0
Date: Tue, 16 Nov 2021 16:14:36 +0000
Message-ID: <140847.rc750437985@nixpkgs.nixlore.dev>
In-Reply-To: <140847.rc750429943@nixpkgs.nixlore.dev>
References: <140847@nixpkgs.nixlore.dev> <140847.rc750429943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140847#discussion_r750437985
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/time-ghc-modules/default.nix b/pkgs/development/tools/time-ghc-modules/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "codedownio";
> +    repo = "time-ghc-modules";
> +    rev = version;
> +    sha256 = "0s6540gllhjn7366inhwa70rdnngnhbi07jn1h6x8a0pi71wdfm9";
> +  };
> +
> +  nativeBuildInputs = [makeWrapper];

if we were to enforce formatting, we would have a check as part of GHA. Otherwise I think we can ignore this kind of detail.
