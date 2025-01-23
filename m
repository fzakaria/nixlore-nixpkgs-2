From: "aawilson" <aawilson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub (2) seems to not support zstd compressed kernel
Date: Thu, 23 Jan 2025 18:11:07 +0000
Message-ID: <249357.c2610614775@nixpkgs.nixlore.dev>
In-Reply-To: <249357@nixpkgs.nixlore.dev>
References: <249357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249357#issuecomment-2610614775
X-GitHub-Login: aawilson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointers, luckily converting over to HVM solved the problem anyway but I appreciate the response. For anyone who finds this ticket on a Google and _also_ uses TornadoVPS: If you are getting panics with `unknown compression format` in them, the maintenance menu in the service console has a conversion to HVM that will probably get you booting again.
