From: "kevinushey" <kevinushey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RStudio's visual markdown editor stays loading forever
Date: Fri, 29 Sep 2023 16:29:53 +0000
Message-ID: <210826.c1741178973@nixpkgs.nixlore.dev>
In-Reply-To: <210826@nixpkgs.nixlore.dev>
References: <210826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210826#issuecomment-1741178973
X-GitHub-Login: kevinushey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other thing you might try, to get a bit more information -- if you right click somewhere in the IDE surface, you should get Inspect Element as a menu option; click that to open the RStudio developer tools. If you then try to open the visual editor while those tools are up, you might get some extra information in the console there regarding what's going wrong. 

You can also click on the Source tab, and try to stop on exception, to see if you can get some useful backtraces -- unfortunately the JS is likely to be obfuscated so it may be challenging to divine the issue just form that.
