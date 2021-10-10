From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cryptography: 3.4.8 -> 35.0.0
Date: Sun, 10 Oct 2021 04:13:21 +0000
Message-ID: <140024.c939403187@nixpkgs.nixlore.dev>
In-Reply-To: <140024@nixpkgs.nixlore.dev>
References: <140024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140024#issuecomment-939403187
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update broke `python3Packages.fido2` and by extension `home-assistant` and a few other packages. I think we might need to revert it.
