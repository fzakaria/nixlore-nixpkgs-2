From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Thu, 13 May 2021 19:19:21 +0000
Message-ID: <122068.c840777168@nixpkgs.nixlore.dev>
In-Reply-To: <122068@nixpkgs.nixlore.dev>
References: <122068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122068#issuecomment-840777168
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The llvm situation wasn't ideal*, but now it seems those regressions might be gone.  I only see the luarocks regression as significant and darwin's [ffmpeg problem](https://github.com/NixOS/nixpkgs/pull/118990#issuecomment-840771267).   However, most of darwin builds still haven't finished &ndash; I hope tomorrow that will be clearer.

So overall we might get lucky and manage to merge tomorrow or over the weekend.
- - -
\* A separate jobset would've been nice.  Maybe the riskiness could've been anticipated; I'm not sure.
