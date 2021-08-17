From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: arithmetic fixes
Date: Tue, 17 Aug 2021 17:28:24 +0000
Message-ID: <130597.rc690578679@nixpkgs.nixlore.dev>
In-Reply-To: <130597.rc689746166@nixpkgs.nixlore.dev>
References: <130597@nixpkgs.nixlore.dev> <130597.rc689746166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130597#discussion_r690578679
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -395,7 +395,7 @@ findInputs() {
>      local -i relHostOffset

I noticed this declaration because you did update the variable's use.
