From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next with systemd privacy fix
Date: Mon, 21 Dec 2020 20:02:26 +0000
Message-ID: <107086.c749170848@nixpkgs.nixlore.dev>
In-Reply-To: <107086@nixpkgs.nixlore.dev>
References: <107086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107086#issuecomment-749170848
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should revert the cc wrapper and bintools changes instead. Everything else looked fine. Stdenv changes need to be tested better before being merged into staging.

TBH, that would also be my preference, the fix for the dynamicLinker for darwin feels more like a hack to me.
