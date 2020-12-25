From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc_multi build input ignored
Date: Fri, 25 Dec 2020 20:35:13 +0000
Message-ID: <107504.c751288796@nixpkgs.nixlore.dev>
In-Reply-To: <107504@nixpkgs.nixlore.dev>
References: <107504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107504#issuecomment-751288796
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks !
It seems to be calling `runCommandCC` on purpose since https://github.com/NixOS/nix/commit/9b63bb88c8873d192b8b01608e5d230817dd3375 by @edolstra (subtle ping), to restore an older behavior (this means it has been removed once).
