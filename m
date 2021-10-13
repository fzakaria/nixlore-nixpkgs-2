From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gnome: Try to reduce output closure
Date: Wed, 13 Oct 2021 19:51:06 +0000
Message-ID: <141533.c942665648@nixpkgs.nixlore.dev>
In-Reply-To: <141533@nixpkgs.nixlore.dev>
References: <141533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141533#issuecomment-942665648
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be about _output_ closure size, not _build_ closure size. Reading through the diff, the graph structure of the derivation closure seems to stay the same.
