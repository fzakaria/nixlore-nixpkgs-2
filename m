From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brscan5: 1.2.9-0 -> 1.3.0-0
Date: Wed, 29 Nov 2023 18:32:26 +0000
Message-ID: <254992.c1832483519@nixpkgs.nixlore.dev>
In-Reply-To: <254992@nixpkgs.nixlore.dev>
References: <254992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254992#issuecomment-1832483519
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That error in the logs is normal and can be ignored, brother's udev rules include a no-longer-supported thing.

> How did you figure out those new offsets ?

I downloaded the deb file, extracted it `ar x brscan5-1.3.0-0.amd64.deb` and `tar -xf data.tar.xz`, then ran strings on it `strings -n 10 --radix=d opt/brother/scanner/brscan5/libsane-brother5.so.1.0.7 | grep "/opt"`
