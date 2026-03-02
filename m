From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard: add dependencies of ReplayGain plugin
Date: Mon, 02 Mar 2026 09:59:14 +0000
Message-ID: <255222.c3983341358@nixpkgs.nixlore.dev>
In-Reply-To: <255222@nixpkgs.nixlore.dev>
References: <255222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255222#issuecomment-3983341358
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see the point of adding another degree of freedom to this expression, if one can achieve the same effect by simply adding another package to the system / user profile. That's because there are no errors when one runs `picard` today, without rsgain in `$PATH`. Also there are dozens of other plugins there that might require more such external executables, and this can become messy if we'd wish to mirror these plugins in the Nix expression. Do you understand?
