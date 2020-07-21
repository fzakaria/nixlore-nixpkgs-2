From: "duairc" <duairc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/networkd: Set Gateway= in [Network] section instead of [Route]
Date: Tue, 21 Jul 2020 15:55:59 +0000
Message-ID: <93589.c661946353@nixpkgs.nixlore.dev>
In-Reply-To: <93589@nixpkgs.nixlore.dev>
References: <93589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93589#issuecomment-661946353
X-GitHub-Login: duairc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated this pull request to set `Gateway=` in the `[Network]` section instead. I've tested it and it fixes the problem and also produces a cleaner `.network` file.
