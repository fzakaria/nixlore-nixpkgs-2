From: "messemar" <messemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs: add ASIX ax99100 out of tree kernel module
Date: Wed, 22 Jun 2022 11:35:00 +0000
Message-ID: <178547.c1162986644@nixpkgs.nixlore.dev>
In-Reply-To: <178547@nixpkgs.nixlore.dev>
References: <178547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178547#issuecomment-1162986644
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you left in the old sha256 so you use the old cached version of the src. it is probably different now

ah, I see. yes the source tarball is a tar.bz2, so fetchzip will possibly not work.
