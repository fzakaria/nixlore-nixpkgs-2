From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cryptography: 3.4.8 -> 35.0.0
Date: Sun, 10 Oct 2021 16:51:16 +0000
Message-ID: <140024.c939514893@nixpkgs.nixlore.dev>
In-Reply-To: <140024@nixpkgs.nixlore.dev>
References: <140024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140024#issuecomment-939514893
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted in #141037 due to breakages in fido2, mitmproxy and a whole lot of downstream packages. We're too close before a release for these kinds of breaking changes.
