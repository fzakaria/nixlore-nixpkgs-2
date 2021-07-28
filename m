From: "rui314" <rui314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: init at 0.9.2
Date: Wed, 28 Jul 2021 05:44:46 +0000
Message-ID: <128889.c888027370@nixpkgs.nixlore.dev>
In-Reply-To: <128889@nixpkgs.nixlore.dev>
References: <128889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128889#issuecomment-888027370
X-GitHub-Login: rui314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jakobrs We can relax the rule to recognize commands as "ld". If we want, we can just treat `ld`, `ld.lld` and `ld.gold` as an ld command, regardless of their location in the directory hierarchy.
