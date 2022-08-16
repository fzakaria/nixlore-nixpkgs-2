From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] exim: 4.95 -> 4.96
Date: Tue, 16 Aug 2022 13:28:49 +0000
Message-ID: <185487.c1216640230@nixpkgs.nixlore.dev>
In-Reply-To: <185487@nixpkgs.nixlore.dev>
References: <185487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185487#issuecomment-1216640230
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out, this actually broke something in my setup, relating to tainted data, although the changelog claims it should only be a warning.
