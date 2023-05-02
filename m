From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: upgrade to 1.2.0
Date: Tue, 02 May 2023 10:59:52 +0000
Message-ID: <229458.c1531273505@nixpkgs.nixlore.dev>
In-Reply-To: <229458@nixpkgs.nixlore.dev>
References: <229458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229458#issuecomment-1531273505
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the libbpf test fix from https://github.com/NixOS/nixpkgs/pull/214485 as I had forgotten about the other PR; it's been a rough few months... Might as well keep tests passing.
(FWIW it was supposed to fix itself after 6.1 but it didn't; I'll look further eventually as time permits but my aarch64 machines are rather tiny so it's painful and thus low priority)
