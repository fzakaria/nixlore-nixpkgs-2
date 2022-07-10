From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim: init at 4.0.1
Date: Sun, 10 Jul 2022 20:32:15 +0000
Message-ID: <165183.c1179794369@nixpkgs.nixlore.dev>
In-Reply-To: <165183@nixpkgs.nixlore.dev>
References: <165183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165183#issuecomment-1179794369
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forget about the default tokenizer, it's [considered legacy as of 4.x](https://nominatim.org/release-docs/latest/customize/Tokenizers/#legacy-tokenizer).
Use ICU instead, all you need is vanilla Postgres+PostGIS.
