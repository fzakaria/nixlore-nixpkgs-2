From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xmonad: put the correct xmonad binary in PATH
Date: Sun, 11 Oct 2020 23:52:44 +0000
Message-ID: <100141.c706788260@nixpkgs.nixlore.dev>
In-Reply-To: <100141@nixpkgs.nixlore.dev>
References: <100141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100141#issuecomment-706788260
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus  ah I looked through the history of this module, and you actually submitted the original pr for the config option (thanks by the way!);  after reading that, I think it wasn't intentional to put the plain `xmonad` in `PATH`, right?


> The one thing I am still worried about a bit is that some people may rely on the following workflow atm

^ It occurs to me now, that you can also always just temporarily disable the `config` option, use plain `xmonad` with recompilation semantics, and re-enable it afterwards...
