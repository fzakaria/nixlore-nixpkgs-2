From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_15: 1.15.13 -> 1.15.14, go_1_16: 1.16.5 -> 1.16.6
Date: Wed, 14 Jul 2021 03:02:24 +0000
Message-ID: <130111.c879547851@nixpkgs.nixlore.dev>
In-Reply-To: <130111@nixpkgs.nixlore.dev>
References: <130111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130111#issuecomment-879547851
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest backporting all of the other `go` / `buildGo{Module,Package}` changes at the same time to limit rebuilds.
