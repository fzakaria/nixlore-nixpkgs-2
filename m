From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltachat-desktop: unstable-2021-08-04 -> 1.21.0
Date: Thu, 09 Sep 2021 19:30:14 +0000
Message-ID: <137144.rc705635985@nixpkgs.nixlore.dev>
In-Reply-To: <137144.rc705160103@nixpkgs.nixlore.dev>
References: <137144@nixpkgs.nixlore.dev> <137144.rc705160103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137144#discussion_r705635985
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix b/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix
> @@ -14,33 +14,19 @@
>  }:
>  
>  let
> -  libdeltachat' = libdeltachat.overrideAttrs (old: rec {

That version would only work on x86_64-linux and x86_64-darwin.
