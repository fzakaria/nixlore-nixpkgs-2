From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: use full path of output in the scripts
Date: Wed, 19 Apr 2023 11:52:23 +0000
Message-ID: <226847.c1514596887@nixpkgs.nixlore.dev>
In-Reply-To: <226847@nixpkgs.nixlore.dev>
References: <226847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226847#issuecomment-1514596887
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my use case, I use it without it being in PATH, and this allows it to work. 

How are you sourcing these scripts but not having `fzf` in PATH?

>  Do you see a problem adding this?

Yes, it's fragile and unnecessary for most (if not almost all) use cases.
