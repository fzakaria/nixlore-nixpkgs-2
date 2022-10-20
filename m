From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deldir: specify iconv library for darwin.
Date: Thu, 20 Oct 2022 21:45:30 +0000
Message-ID: <196979.rc1001147907@nixpkgs.nixlore.dev>
In-Reply-To: <196979.rc1001141141@nixpkgs.nixlore.dev>
References: <196979@nixpkgs.nixlore.dev> <196979.rc1001141141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196979#discussion_r1001147907
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -498,6 +498,7 @@ let
>  
>    packagesWithBuildInputs = {
>      # sort -t '=' -k 2

Sorting has been lost long ago :). We should probably remove that line (not in this PR).
