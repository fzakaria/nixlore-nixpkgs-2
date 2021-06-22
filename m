From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtbase-5.15.2 fails to build
Date: Tue, 22 Jun 2021 09:27:48 +0000
Message-ID: <127688.c865813260@nixpkgs.nixlore.dev>
In-Reply-To: <127688@nixpkgs.nixlore.dev>
References: <127688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127688#issuecomment-865813260
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would guess that this problem is probably related to compiler infrastructure (e.g. maybe some defaults in compilers changed), which caused previously working code to stop compiling because the compiler became more strict. (I couldn't find any change which would touch the qtbase derivation directly)
