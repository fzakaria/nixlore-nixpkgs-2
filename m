From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable SimpleDRM in the kernel config
Date: Wed, 19 Jan 2022 00:01:28 +0000
Message-ID: <155533.c1015942627@nixpkgs.nixlore.dev>
In-Reply-To: <155533@nixpkgs.nixlore.dev>
References: <155533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155533#issuecomment-1015942627
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changing them to built-ins was deemed unacceptable by other contributors in the previous discussion. (¯\_(ツ)_/¯)

Where though? :thinking:
The only comment in #142015 about that I see is
> IMHO, this all should be M and made configurable.
> Boards without any graphical output (except serial) don't need to have all the drm stuff in their initrd.

But these boards already have framebuffer modules built-in the kernel and having DRM built-in shouldn't hurt them
