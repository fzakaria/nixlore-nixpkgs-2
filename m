From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins.forgit: unstable-2022-10-14 -> 23.04.0
Date: Tue, 04 Apr 2023 13:41:46 +0000
Message-ID: <224652.c1495998329@nixpkgs.nixlore.dev>
In-Reply-To: <224652@nixpkgs.nixlore.dev>
References: <224652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224652#issuecomment-1495998329
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It was taking the fzf plugin instead of the application, which made it not work. (And I don't know how to make it take the correct one)

This is because fishPlugins.fzf was newly added by #220384.
FYI: I added `pkgs` to inputs in this PR, #224441.
