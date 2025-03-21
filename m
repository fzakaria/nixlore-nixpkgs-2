From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/test-driver: It's to difficult to get dedicated windows for each VM under test
Date: Fri, 21 Mar 2025 15:32:07 +0000
Message-ID: <144742.c2743733757@nixpkgs.nixlore.dev>
In-Reply-To: <144742@nixpkgs.nixlore.dev>
References: <144742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144742#issuecomment-2743733757
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So to get a good interactive experience, a user has to
> 
>     * use the  `driverInteractive` attribute
> 
>     * pass the `--interactive` flag and
> 
>     * set the `QEMU_OPTS` environment variable to `-display gtk`

After learning a lot since first creating this issue, I think the fixable part of this was the `QEMU_OPTS` part.
I cannot reproduce that part of the issue anymore, so it seems to have been fixed.

Thanks @Ma27 for kindly creating a small PoC and telling me this at #OceanSprint!
