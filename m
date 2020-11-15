From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "lvm2-activation-generator: lvmconfig failed" displayed during boot etc.
Date: Sun, 15 Nov 2020 07:09:07 +0000
Message-ID: <103188.c727526586@nixpkgs.nixlore.dev>
In-Reply-To: <103188@nixpkgs.nixlore.dev>
References: <103188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103188#issuecomment-727526586
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lvm seems to have its default hard coded so we don't need to copy over the whole file. To fix the loading error I just added an almost empty configuration to make the warning go away: https://github.com/NixOS/nixpkgs/pull/103876
