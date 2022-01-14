From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] rustc: 1.57.0 -> 1.58.0
Date: Fri, 14 Jan 2022 00:50:59 +0000
Message-ID: <154935.c1012650721@nixpkgs.nixlore.dev>
In-Reply-To: <154935@nixpkgs.nixlore.dev>
References: <154935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154935#issuecomment-1012650721
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building on darwin is a hassle.  Stdenv is broken on staging, it fails on master because it needs several other changes from staging.

I'm okay with merging as it seems fine on linux and I'll check darwin again once staging has stabilised.
