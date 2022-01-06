From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: should only warn about KVM on Linux
Date: Thu, 06 Jan 2022 19:37:59 +0000
Message-ID: <148305.c1006879667@nixpkgs.nixlore.dev>
In-Reply-To: <148305@nixpkgs.nixlore.dev>
References: <148305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148305#issuecomment-1006879667
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your patience with reviewing this.

I did what you suggested and used `lib.optionalString`.

I inlined the Linux-specific arguments to makeWrapper as well, but I left them inside a template expression because that works better for placing the required newlines after that optional expression.
