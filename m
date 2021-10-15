From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualized hosts failing to start guest VM after qemu update 6.0.0 -> 6.1.0
Date: Fri, 15 Oct 2021 10:57:13 +0000
Message-ID: <141596.c944206132@nixpkgs.nixlore.dev>
In-Reply-To: <141596@nixpkgs.nixlore.dev>
References: <141596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141596#issuecomment-944206132
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[The default for `x86_64`](https://qemu-project.gitlab.io/qemu/system/qemu-cpu-models.html#default-x86-cpu-models), `-cpu qemu64`, also works fine.

After all, this seems like an upstream issue.
