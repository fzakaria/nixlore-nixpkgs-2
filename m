From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] perl: 5.32.1 -> 5.34.0
Date: Tue, 15 Jun 2021 23:48:02 +0000
Message-ID: <126962.rc652247683@nixpkgs.nixlore.dev>
In-Reply-To: <126962.patch.73de228e716e@nixpkgs.nixlore.dev>
References: <126962@nixpkgs.nixlore.dev> <126962.patch.73de228e716e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126962#discussion_r652247683
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -37,15 +37,11 @@ let
>      patches =
>        [
>          # Do not look in /usr etc. for dependencies.
> -        (if (versionOlder version "5.31.1") then ./no-sys-dirs-5.29.patch

Should `no-sys-dirs-5.29.patch` be deleted as well?
