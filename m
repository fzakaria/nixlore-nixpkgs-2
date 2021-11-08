From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Misc cleanups and minor formatting
Date: Mon, 08 Nov 2021 21:04:36 +0000
Message-ID: <145101.rc745091454@nixpkgs.nixlore.dev>
In-Reply-To: <145101.patch.dfa195e3543d@nixpkgs.nixlore.dev>
References: <145101@nixpkgs.nixlore.dev> <145101.patch.dfa195e3543d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145101#discussion_r745091454
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gkrellm/default.nix b/pkgs/applications/misc/gkrellm/default.nix
> @@ -15,8 +15,6 @@
>  , wrapGAppsHook
>  }:
>  
> -with lib;

there is a `optionals` below that needs to be changed to `lib.optionals` or `lib.optional`
