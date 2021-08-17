From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: arithmetic fixes
Date: Tue, 17 Aug 2021 06:35:36 +0000
Message-ID: <130597.rc690075536@nixpkgs.nixlore.dev>
In-Reply-To: <130597.rc689746166@nixpkgs.nixlore.dev>
References: <130597@nixpkgs.nixlore.dev> <130597.rc689746166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130597#discussion_r690075536
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -395,7 +395,7 @@ findInputs() {
>      local -i relHostOffset

Thank you, you're right, I forgot that one.
