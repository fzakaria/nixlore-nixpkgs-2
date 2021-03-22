From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 21.0.0 -> 21.0.1
Date: Mon, 22 Mar 2021 08:06:37 +0000
Message-ID: <117145.rc598494871@nixpkgs.nixlore.dev>
In-Reply-To: <117145.rc598347522@nixpkgs.nixlore.dev>
References: <117145@nixpkgs.nixlore.dev> <117145.rc598347522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117145#discussion_r598494871
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix
> @@ -62,6 +53,12 @@ stdenv.mkDerivation rec {
>      outputHash = "sha256-xKlFFQXd2U513KZKQa7ttSFNX2gxVr9hNsvyaoN/rEE=";

hmm, i did set both sha256's to an invalid checksum but this one does not change. Will investigate that tonight.
