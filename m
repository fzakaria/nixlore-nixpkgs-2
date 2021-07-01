From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc: 2.32-35 -> 2.33-42
Date: Thu, 01 Jul 2021 14:02:53 +0000
Message-ID: <111616.c872274351@nixpkgs.nixlore.dev>
In-Reply-To: <111616@nixpkgs.nixlore.dev>
References: <111616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111616#issuecomment-872274351
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  What do you think? 

I'm not quite sure (though I also don't consider myself sufficiently qualified to take such a decision on my own). A few notes:

* IIRC this didn't happen on each glibc bump (the last time we updated bootstrap tools was IIRC when doing `glibc: 2.27 -> 2.30`) or is this kind of a new problem?
* Is the GCC build which is selecting the wrong libc an issue with our build-system or an upstream-bug (or is there a good reason for this I'm not aware of?).
* Could we run into problems (in the next bootstrapping stage at least) because of a potential mixup of libc versions (or is gcc in fact the only problematic program here)?

But I guess it's perhaps easier to go that route when everything's clarified :)
