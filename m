From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireplumber: backport a fix for no sound in VMs
Date: Thu, 07 Jul 2022 18:29:31 +0000
Message-ID: <180560.r1032000854@nixpkgs.nixlore.dev>
In-Reply-To: <180560@nixpkgs.nixlore.dev>
References: <180560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180560#pullrequestreview-1032000854
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know enough Lua to really tell what is going on here and it doesn't actually look like the variable that gets renamed in the patch is actually used anywhere? Either way, seems straightforward enough so +1 if you have means to test this and it does indeed fix the issue.
