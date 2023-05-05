From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system.boot.kernel: warn about requiredKernelConfig limitations
Date: Fri, 05 May 2023 06:01:15 +0000
Message-ID: <228000.c1535743978@nixpkgs.nixlore.dev>
In-Reply-To: <228000@nixpkgs.nixlore.dev>
References: <228000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228000#issuecomment-1535743978
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> options change names between kernel releases (sometimes)

That's okay!  You want a failure when that happens in order to let you know that you need to update the `requiredKernelConfig` to follow the kernel's name change.
