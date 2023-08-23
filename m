From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gramps: 5.1.4 -> 5.1.6
Date: Wed, 23 Aug 2023 12:24:49 +0000
Message-ID: <250953.c1689869154@nixpkgs.nixlore.dev>
In-Reply-To: <250953@nixpkgs.nixlore.dev>
References: <250953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250953#issuecomment-1689869154
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer The tests seem to try to write to a file in the nix store, which fails. I have disabled them in the last commit, if you know a better way to fix them, let me know
