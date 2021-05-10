From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak bson and mongoDB
Date: Mon, 10 May 2021 11:32:37 +0000
Message-ID: <122428.c836584363@nixpkgs.nixlore.dev>
In-Reply-To: <122428@nixpkgs.nixlore.dev>
References: <122428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122428#issuecomment-836584363
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it is! We've reworked how this works in haskellPackages, so it does evaluate again and we'll do an automatic sweep to make it being built by hydra again.
