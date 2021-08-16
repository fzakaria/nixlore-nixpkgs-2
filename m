From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: arithmetic fixes
Date: Mon, 16 Aug 2021 18:00:31 +0000
Message-ID: <130597.rc689746166@nixpkgs.nixlore.dev>
In-Reply-To: <130597.patch.9746d106e4d6@nixpkgs.nixlore.dev>
References: <130597@nixpkgs.nixlore.dev> <130597.patch.9746d106e4d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130597#discussion_r689746166
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -395,7 +395,7 @@ findInputs() {
>      local -i relHostOffset

You wanted this `-i` removed, right?
