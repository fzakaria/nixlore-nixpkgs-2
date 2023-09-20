From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottles: fix GStreamer on 32 bit apps
Date: Wed, 20 Sep 2023 15:28:27 +0000
Message-ID: <248898.rc1331811962@nixpkgs.nixlore.dev>
In-Reply-To: <248898.patch.dd2277f8b23b@nixpkgs.nixlore.dev>
References: <248898@nixpkgs.nixlore.dev> <248898.patch.dd2277f8b23b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248898#discussion_r1331811962
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/fhsenv.nix b/pkgs/applications/misc/bottles/fhsenv.nix
> @@ -1,7 +1,6 @@
>  { buildFHSEnv
>  , symlinkJoin
>  , bottles-unwrapped
> -, gst_all_1

How exactly is this supposed to change anything about an eval result? Unused args don't matter; nix is lazy.
