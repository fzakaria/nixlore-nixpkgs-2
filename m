From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio Support for Dell XPS 17 9700
Date: Wed, 21 Jul 2021 07:38:14 +0000
Message-ID: <130882.c883964122@nixpkgs.nixlore.dev>
In-Reply-To: <130882@nixpkgs.nixlore.dev>
References: <130882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130882#issuecomment-883964122
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Mic92 but I'm still a little lost at what exactly I'm supposed to be doing here. The two examples you posted seems quite different to me.

I'm not super familiar with how how linux kernel modules work to be honest.

I guess what is confusing to me is that it is not totally clear what the build outputs of this soundwire-dkms package should be, or how exactly to produce them, especially without using the provided makefile. Should I be recursing in to the individual directories and running the makefiles there?

arch linux also seems to have a PKGBUILD for this exact package, and all they seem to do is:

```
 install -dm755 "$pkgdir/usr/src"
 cp -r "$srcdir/$_pkgname" "$pkgdir/usr/src/soundwire-$pkgver"
```

can this be used as a template?
