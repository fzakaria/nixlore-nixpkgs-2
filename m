From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudcompare: fix missing libxt pcl plugins
Date: Sat, 13 May 2023 18:59:26 +0000
Message-ID: <230587.c1546731157@nixpkgs.nixlore.dev>
In-Reply-To: <230587@nixpkgs.nixlore.dev>
References: <230587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230587#issuecomment-1546731157
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The store path you reference there `/nix/store/b0v7np2adafp71xh91yvlblc4m9a4a1x-cloudcompare-2.12.4/` is indeed broken for me in the way you describe.

But it's not broken in the parent commit of your patch, nor current master. I also checked a pure NixOS system. I think the issue might have been fixed in an upstream library?
