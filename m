From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_5_7: init at 5.7.1
Date: Tue, 09 Jun 2020 13:56:14 +0000
Message-ID: <89820.c641313786@nixpkgs.nixlore.dev>
In-Reply-To: <89820@nixpkgs.nixlore.dev>
References: <89820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89820#issuecomment-641313786
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did extract the `hardenedLinuxPackagesFor` into a separate commit to document that change independently and so that we could easily revert it if we want. I didn't make any actual changes.

On my system the kernel is still running fine without any noticeable regressions:
```console
$ uptime
 15:50:18  up  20:44,  1 user,  load average: 0.63, 0.65, 0.64
```

So let's give this a go :)

> I think this is OK for now but this needs to be fixed ASAP :D

Agreed

> I am not sure what the best way forward would be, I don't want the different kernel variations to become unwieldy...

Yes, this already seems quite difficult to manage (hardened/libre patches, different major versions, feature/configuration overrides, etc.) even though our abstractions seem to help a lot to manage the complexity.

@NeQuissimus anyway, thanks a lot for maintaining the Linux kernel :)
