From: "celesrenata" <celesrenata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Wed, 22 Jan 2025 03:12:07 +0000
Message-ID: <260754.c2606194614@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2606194614
X-GitHub-Login: celesrenata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@celesrenata](https://github.com/celesrenata) What do you mean by this comment?
> 
> > ```
> >   # Currently do not build for 6.12.
> > ```
> 
> I remember having trouble building vendor kernels newer than 6.6..

In 6.11+ the 8821AU module will not build, however, it is included in 6.13 natively. It is just a note for that kernel module, it is not used by the rpi5 by any builtin hardware, it is just a usb driver for a wireless dongle.

From my experience, vendor kernels are hit or miss, the ones I provided will work.  I have had better luck by cherry picking revisions at random than using any official release/tag.
