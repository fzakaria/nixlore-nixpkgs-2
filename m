From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 4.23.0 -> 5.9.0
Date: Wed, 13 Jan 2021 20:47:03 +0000
Message-ID: <109090.c759729506@nixpkgs.nixlore.dev>
In-Reply-To: <109090@nixpkgs.nixlore.dev>
References: <109090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109090#issuecomment-759729506
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is failing to build because it needs sip 5. There is a [draft PR](https://github.com/NixOS/nixpkgs/pull/106550) that works, but it is currently blocked on [another PR](https://github.com/NixOS/nixpkgs/pull/108041).
