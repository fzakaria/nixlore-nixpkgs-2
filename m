From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neomutt: 20220429 -> 20230407
Date: Mon, 24 Apr 2023 17:46:03 +0000
Message-ID: <222716.c1520583216@nixpkgs.nixlore.dev>
In-Reply-To: <222716@nixpkgs.nixlore.dev>
References: <222716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222716#issuecomment-1520583216
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afh the one that's reliably causing the segfault contains 45500 emails right now.
When I first encountered the issue, it was probably a little less %) 

But now that I see it, I missed a potential fix in https://github.com/neomutt/neomutt/issues/3773
Will check that and report back here. If this fixes the problem, I'll report back to upstream and I'd be fine temporarily applying it (we all should test neomutt for a few days on our machines before merging it).

EDIT: with the patch from https://github.com/neomutt/neomutt/issues/3773#issuecomment-1493295144 it seems to work. Let's all test our neomutt with this patch for a few days and if we encounter no additional issues, I'm in favor of merging. cc @RaitoBezarius @afh 

Also, sorry for my long response times, this got buried under a lot of other stuff and I was away for the entire weekend.
