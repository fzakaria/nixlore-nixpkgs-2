From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mixxx package: USB HID devices are not being detected; "account needs write access to USB HID controllers"
Date: Fri, 29 Sep 2023 21:33:06 +0000
Message-ID: <257502.c1741512313@nixpkgs.nixlore.dev>
In-Reply-To: <257502@nixpkgs.nixlore.dev>
References: <257502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257502#issuecomment-1741512313
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to add the package to `services.udev.packages`
