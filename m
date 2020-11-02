From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc9: add patches required for target musl
Date: Mon, 02 Nov 2020 21:39:07 +0000
Message-ID: <101189.c720739562@nixpkgs.nixlore.dev>
In-Reply-To: <101189@nixpkgs.nixlore.dev>
References: <101189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101189#issuecomment-720739562
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.2.1 update may be better tackled separately? It's not widely adopted in musl-based distros "yet" AFAICT... Alpine used it with patches, and just past few days bumped to git and calling for a 1.2.2 on the mailing list[1].

Which makes me think perhaps we should wait until that settles a bit? :)

[1] https://www.openwall.com/lists/musl/2020/10/30/13
