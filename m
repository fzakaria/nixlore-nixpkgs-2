From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Arcan environment
Date: Sun, 04 Jul 2021 13:19:46 +0000
Message-ID: <128970.c873589301@nixpkgs.nixlore.dev>
In-Reply-To: <128970@nixpkgs.nixlore.dev>
References: <128970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128970#issuecomment-873589301
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news: it runs OK.

Bad news: it does not work with vendored OpenAL, because CMake tries to download stuff inside build phase.
