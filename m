From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add uutils-coreutils stdenv
Date: Tue, 05 Nov 2024 14:52:34 +0000
Message-ID: <116274.c2457384860@nixpkgs.nixlore.dev>
In-Reply-To: <116274@nixpkgs.nixlore.dev>
References: <116274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116274#issuecomment-2457384860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it is now mature enough to replace gnu.

No, it isn't. eg autoconf relies on many very exact behaviors and breaks without them.

> If this is still being worked on - what about using uutils findutils and uutils diffutils as well?

Currently not and I haven't thought about this.
