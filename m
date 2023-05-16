From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: hooks support
Date: Tue, 16 May 2023 16:09:25 +0000
Message-ID: <232250.c1549966111@nixpkgs.nixlore.dev>
In-Reply-To: <232250@nixpkgs.nixlore.dev>
References: <232250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232250#issuecomment-1549966111
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, I do not consider hooks managed outside of nixos.  I focus on the UX to define hooks.  Whether hooks are put in `hooks/qemu.d` or `hooks/qemu` is a implementation detail.

Say I have three hooks for qemu, I would like to specify them like this instead of merging them into one hook.

```
virtualisation.libvirtd.hooks.qemu = [ hook0 hook1 hook2 ];
```
