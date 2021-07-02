From: "mkgvt" <mkgvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Permissions on /var/cache/locatedb prevent mlocate from being used except by root
Date: Fri, 02 Jul 2021 16:50:06 +0000
Message-ID: <128880.c873130242@nixpkgs.nixlore.dev>
In-Reply-To: <128880@nixpkgs.nixlore.dev>
References: <128880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128880#issuecomment-873130242
X-GitHub-Login: mkgvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @wentasah. It turned out to be operator error. I didn't realize when I created a script that does some post processing of the output that I should use `/run/wrappers/bin/locate` rather than `/run/current-system/sw/bin/locate`. Fixing the script solved the problem.
