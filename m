From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut-bin: init at 3.33.1
Date: Sun, 10 Jan 2021 02:01:17 +0000
Message-ID: <108512.rc554497442@nixpkgs.nixlore.dev>
In-Reply-To: <108512.rc554319457@nixpkgs.nixlore.dev>
References: <108512@nixpkgs.nixlore.dev> <108512.rc554319457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108512#discussion_r554497442
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lossless-cut-bin/linuxbin.nix b/pkgs/applications/video/lossless-cut-bin/linuxbin.nix
> @@ -0,0 +1,83 @@
> +# Binary currently ususable (but is build successfully).

I tried but it still doesn't work.
I'll remove it.
It doesn't affect the current build result, though, as it's is in the `passthru`, and isn't used in the output.
The working appimage build are currently used for platforms like linux and BSD.
