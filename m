From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfsprogs: removed unneeded make configure invocation and build inputs
Date: Sat, 29 Jul 2023 13:06:20 +0000
Message-ID: <233765.c1656726534@nixpkgs.nixlore.dev>
In-Reply-To: <233765@nixpkgs.nixlore.dev>
References: <233765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233765#issuecomment-1656726534
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just run `make configure` in the source tree should work (very likely that upstream also produce the release tarballs this way). Another option is adding `autoreconfHook` to `nativeBuildInputs`, it handles everything for you.
