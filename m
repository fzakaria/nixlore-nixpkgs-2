From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fcitx5: 5.0.3 -> 5.0.4
Date: Fri, 15 Jan 2021 12:52:07 +0000
Message-ID: <109426.rc558286597@nixpkgs.nixlore.dev>
In-Reply-To: <109426.rc558026726@nixpkgs.nixlore.dev>
References: <109426@nixpkgs.nixlore.dev> <109426.rc558026726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109426#discussion_r558286597
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/sources.json b/pkgs/tools/inputmethods/fcitx5/sources.json
> @@ -0,0 +1,79 @@
> +{

Even if nix-prefetch works, I don't want to rely on such badly maintained and unreliable tool. I'd rather use a centralized `source.json` instead.
