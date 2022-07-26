From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termscp: 0.8.2 -> 0.9.0
Date: Tue, 26 Jul 2022 10:56:31 +0000
Message-ID: <182947.c1195330414@nixpkgs.nixlore.dev>
In-Reply-To: <182947@nixpkgs.nixlore.dev>
References: <182947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182947#issuecomment-1195330414
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After adding Cocoa to the inputs:
```
       >   = note: Undefined symbols for architecture x86_64:
       >             "_OBJC_CLASS_$_NSImage", referenced from:
       >                 objc-class-ref in libmac_notification_sys-2ac3330293fe41fe.rlib(notify.o)
       >           ld: symbol(s) not found for architecture x86_64
```
