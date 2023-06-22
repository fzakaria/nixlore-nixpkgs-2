From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Cannot import `tkinter`
Date: Thu, 22 Jun 2023 11:34:15 +0000
Message-ID: <238990.c1602482242@nixpkgs.nixlore.dev>
In-Reply-To: <238990@nixpkgs.nixlore.dev>
References: <238990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238990#issuecomment-1602482242
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suppose rebuilding `python310Packages.tkinter.src` and `python310Packages.tkinter` on `x86_64-linux` should be sufficient.

There is no explicit job for `python310Packages.tkinter.src`. Not having dived into the issue further, we may choose to replace it with `python310Full`.
