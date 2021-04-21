From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hunter: init at 1.3.5
Date: Wed, 21 Apr 2021 20:13:12 +0000
Message-ID: <120084.c824328210@nixpkgs.nixlore.dev>
In-Reply-To: <120084@nixpkgs.nixlore.dev>
References: <120084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120084#issuecomment-824328210
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm? How did it compile for me?
> 
> > Result of `nixpkgs-review pr 120084` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> > 1 package built:
> > ```
> > * hunter
> > ```
> 
> Despite there not being any changes in between thinking

@legendofmiracles magnetophon had issues because of his build machine. OPNA2608 had issues because he's on darwin, and I forgot to add some deps. For r-rmcgibbo it didn't compile because they built it on aarch64 which is currently not supported by hunter. All of these issues had nothing to do with 64bit linux, that's why it built for you from the first try.

If I had any other machines rather than `x86_64-linux`, these issues would have been fixed already.

@OPNA2608 that's weird, I haven't had that happen. Though it's good to know that it now builds on darwin too. :slightly_smiling_face:
