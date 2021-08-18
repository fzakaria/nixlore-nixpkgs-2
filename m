From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: arithmetic fixes
Date: Wed, 18 Aug 2021 06:59:30 +0000
Message-ID: <130597.rc690956007@nixpkgs.nixlore.dev>
In-Reply-To: <130597.rc689746166@nixpkgs.nixlore.dev>
References: <130597@nixpkgs.nixlore.dev> <130597.rc689746166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130597#discussion_r690956007
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -395,7 +395,7 @@ findInputs() {
>      local -i relHostOffset

Yes, you're right on this one.
