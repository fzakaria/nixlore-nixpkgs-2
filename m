From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Heroic Game Launcher repackaging
Date: Tue, 23 Aug 2022 22:59:25 +0000
Message-ID: <187960.rc953174746@nixpkgs.nixlore.dev>
In-Reply-To: <187960.rc953173781@nixpkgs.nixlore.dev>
References: <187960@nixpkgs.nixlore.dev> <187960.rc953173781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187960#discussion_r953174746
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
> @@ -1,39 +1,69 @@
> [...]
> +
> +, autoPatchelfHook
> +, stdenv
> +, zlib
> +}:
> +
> +mkYarnPackage rec {
> +  pname = "heroic-original";

I'd like a second opinion on this change.  I went with the name `heroic-original` to be consistent with Lutris, which serves a similar purpose to Heroic, and they are now structured similarly.  I have no preference myself, but I want to be following current conventions in nixpkgs.
