From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb_{10, 11}: polish the cmakeFlags
Date: Fri, 16 Oct 2020 17:46:43 +0000
Message-ID: <100070.c710301720@nixpkgs.nixlore.dev>
In-Reply-To: <100070@nixpkgs.nixlore.dev>
References: <100070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100070#issuecomment-710301720
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know of any programs using lldb in this way, but it leads to linking errors that are hard to track.

I only asked, because it is different from llvm. I'll have another look at it later, maybe RTTI isn't needed anymore, quite some time has passed since it was enabled :)
