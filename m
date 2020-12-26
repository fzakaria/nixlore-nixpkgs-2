From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: disable module signing
Date: Sat, 26 Dec 2020 12:39:15 +0000
Message-ID: <107625.c751352153@nixpkgs.nixlore.dev>
In-Reply-To: <107625@nixpkgs.nixlore.dev>
References: <107625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107625#issuecomment-751352153
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Intentionally so. Without enforcing signatures or otherwise preventing root from loading modules, lockdown is pretty pointless AFAICT.
