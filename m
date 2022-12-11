From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-12-09
Date: Sun, 11 Dec 2022 02:58:05 +0000
Message-ID: <205270.c1345442227@nixpkgs.nixlore.dev>
In-Reply-To: <205270@nixpkgs.nixlore.dev>
References: <205270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205270#issuecomment-1345442227
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd 252.3 is out, I wish to get it in this cycle as it fixes a nasty bug in systemd-boot cmdline handling.
changes: https://github.com/systemd/systemd-stable/compare/v252.1...v252.3
the fix: https://github.com/systemd/systemd-stable/commit/7ca40a8b086f0eca26637abf07df81a17dfe65b4

This is NOT urgent as it only affects those using EFISTUB.
