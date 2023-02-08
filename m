From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shiori: 1.5.2 -> 1.5.3
Date: Wed, 08 Feb 2023 14:45:04 +0000
Message-ID: <183849.c1422709680@nixpkgs.nixlore.dev>
In-Reply-To: <183849@nixpkgs.nixlore.dev>
References: <183849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183849#issuecomment-1422709680
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny Merged with failing tests, not good.

This version made it into 22.11, so we shipped a broken release, which was completely avoidable.

Backporting 2.5.4 to resolve this mess.
