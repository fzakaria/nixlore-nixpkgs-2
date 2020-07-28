From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] haskellPackages.haskell-language-server: 0.2.0.0 -> 0.2.2.0
Date: Tue, 28 Jul 2020 20:41:12 +0000
Message-ID: <93768.c665271699@nixpkgs.nixlore.dev>
In-Reply-To: <93768@nixpkgs.nixlore.dev>
References: <93768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93768#issuecomment-665271699
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Guillaumedesforges, I am sorry, no. I had a chat with lukelau in the hls freenode room. The issue seems to be simple and generic. The test needs the binary in the PATH and they wrote a hack accessing dist-newstyle to discover the binaries. They consider it a bug. They encouraged me to fix it because they were were. Busy, but I am also on holidays so I forgot about. You can pick between making a simple PR to hls, opening an issue or waiting for me or then to fix it. Although the latter might be risky without an issue...
