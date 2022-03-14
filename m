From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce: init at 0.0.10
Date: Mon, 14 Mar 2022 17:57:50 +0000
Message-ID: <162984.rc826235604@nixpkgs.nixlore.dev>
In-Reply-To: <162984.rc825496160@nixpkgs.nixlore.dev>
References: <162984@nixpkgs.nixlore.dev> <162984.rc825496160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162984#discussion_r826235604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  cargoSha256 = "BwB3KgmI5XnZ5uHv6f+kGKBzpyxPWcoKvF7qw90eorI=";
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    python3Full
> +    perl
> +    autoPatchelfHook

> Maybe making a wrapper that adds the proper path to LD_LIBRARY_PATH is more sensible?

or only using patchelf. autoPatchelfHook is normally used with downloaded blobs only.
