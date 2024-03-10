From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Sun, 10 Mar 2024 13:17:52 +0000
Message-ID: <248547.c1987227270@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1987227270
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, yes, the order from your edited comment is mostly correct

Yeah sorry for editing a bunch. I realized a bunch of things immediately after posting. 

> Except for the `RT_RPATH` bit

Oh is RT_RPATH evaluated before $LD_PRELOAD? I wish the man pages had a chronological list somewhere. RPATH being before LD_PRELOAD would actually be really good news for me. 

> [...] which is also deprecated AFAIK

The docs still say that, but I hope RPATH gets un-deprecated. I really want to be able to make binaries that have consistient behavior regardless of the ENV. Either that, or a way to set the ENV for a bin without it being inherited by child processes.
