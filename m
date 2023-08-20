From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/teeworlds: add more configuration options
Date: Sun, 20 Aug 2023 07:51:47 +0000
Message-ID: <247668.r1585828711@nixpkgs.nixlore.dev>
In-Reply-To: <247668@nixpkgs.nixlore.dev>
References: <247668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247668#pullrequestreview-1585828711
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the overall intent of this. But I am a bit torn on whether or not we should track the default values ourselves. This has a chance that they diverge from upstream, but it allows us to use them in some other ways during evaluation.

One thing down in `ExecStart` you should use `cfg.package` , now that you have introduced it. For some reason I cannot comment on that line.
