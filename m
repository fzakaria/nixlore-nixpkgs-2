From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrading to NixOS 20.09, some applications do not start when using linuxPackages_hardened, complaining about chrome-sandbox
Date: Wed, 27 Mar 2024 02:18:06 +0000
Message-ID: <97682.c2021797661@nixpkgs.nixlore.dev>
In-Reply-To: <97682@nixpkgs.nixlore.dev>
References: <97682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97682#issuecomment-2021797661
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hate to say it, but I'm not sure there's a proper way to solve this without moving all these Electron apps to proper source-based builds

... which, like, we should be doing anyway, there are very good security reasons to, but there are also reasons it's hard and hasn't happened yet
