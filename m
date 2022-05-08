From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Enable crash reporter by default.
Date: Sun, 08 May 2022 16:57:42 +0000
Message-ID: <171900.c1120452361@nixpkgs.nixlore.dev>
In-Reply-To: <171900@nixpkgs.nixlore.dev>
References: <171900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171900#issuecomment-1120452361
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me crash reports without debug symbols seem better than nothing at all. You can at lest quantify what crashes are occurring and get some idea of how frequently. Especially if a user attaches their email then maybe Mozilla can reach out for a symbolized back trace. My preference would be to merge this now, then we can hopefully try to fix symbols in a second step (although I don't know anything about this myself). I also don't see a need to tie the default to if debugging symbols are enabled because to me it seems that some reports are still better than no crash reports. But IDK if we have a good contact at mozilla to actually confirm that.
