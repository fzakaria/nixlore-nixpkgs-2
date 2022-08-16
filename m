From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsflash: fix adding xdg-open to PATH
Date: Tue, 16 Aug 2022 16:01:14 +0000
Message-ID: <186982.c1216839202@nixpkgs.nixlore.dev>
In-Reply-To: <186982@nixpkgs.nixlore.dev>
References: <186982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186982#issuecomment-1216839202
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to patch xdg-open to use the portal to launch apps without rebuilding everything that depends on it, or you might want to replace it entirely eg with [handlr](https://github.com/chmln/handlr).
