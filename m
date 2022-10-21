From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmctl: fix version encoded inside binary
Date: Fri, 21 Oct 2022 01:18:13 +0000
Message-ID: <184978.c1286336497@nixpkgs.nixlore.dev>
In-Reply-To: <184978@nixpkgs.nixlore.dev>
References: <184978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184978#issuecomment-1286336497
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update script is not being triggered because it is missing:

> passthru.updateScript = ./update.sh;

@JoshVanL Can you make a PR fixing that?
