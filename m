From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mmtc: init at 0.2.6
Date: Thu, 03 Dec 2020 12:29:25 +0000
Message-ID: <105702.rc535187992@nixpkgs.nixlore.dev>
In-Reply-To: <105702.rc534936012@nixpkgs.nixlore.dev>
References: <105702@nixpkgs.nixlore.dev> <105702.rc534936012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105702#discussion_r535187992
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mmtc/default.nix b/pkgs/applications/audio/mmtc/default.nix
> @@ -0,0 +1,40 @@
> +{ callPackage, fetchFromGitHub, rustPlatform, stdenv }:
> +
> +let
> +  rust = (let
> +    mozilla = fetchFromGitHub {
> +      owner = "mozilla";
> +      repo = "nixpkgs-mozilla";

> I don't think this is acceptable in nixpkgs.

I guess that's why, I will close this then
