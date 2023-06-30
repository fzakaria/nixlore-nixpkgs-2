From: "emily-is-my-username" <emily-is-my-username@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit ignore deepClone and does a shallow clone anyway
Date: Fri, 30 Jun 2023 23:29:00 +0000
Message-ID: <179788.c1615274053@nixpkgs.nixlore.dev>
In-Reply-To: <179788@nixpkgs.nixlore.dev>
References: <179788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179788#issuecomment-1615274053
X-GitHub-Login: emily-is-my-username
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wcole3 Disabling the optimized shallow clone when `--deepClone` is explicitly requested worked for me [(patch here)](https://github.com/emily-is-my-username/nixpkgs/commit/ad945416620b651dce0857c75377d979e7a8ac71)
