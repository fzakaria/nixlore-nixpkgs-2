From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 2.1.2 -> 2.2.0
Date: Tue, 29 Nov 2022 06:42:50 +0000
Message-ID: <203547.c1330156692@nixpkgs.nixlore.dev>
In-Reply-To: <203547@nixpkgs.nixlore.dev>
References: <203547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203547#issuecomment-1330156692
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> arch.mk:10: *** Could not determine CPU architecture of aarch64-unknown-linux-gnu. Try hacking around in arch.mk. Stop.
> ```

I wrote my earlier comment before I read this. I'll take a closer look but if it really seems Rack just isn't going to have aarch64 support I'll change the `platforms` to reflect that.
