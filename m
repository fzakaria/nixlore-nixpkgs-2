From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 253.3 -> 253.5
Date: Mon, 29 May 2023 20:04:23 +0000
Message-ID: <229610.c1567474312@nixpkgs.nixlore.dev>
In-Reply-To: <229610@nixpkgs.nixlore.dev>
References: <229610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229610#issuecomment-1567474312
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius im a bit confused about the `.osrel` remark. Aren't you supposed to _Add_ that section yourself when building a UKI? it shouldn't be in the plain `linuxaa64.efi.stub` file.

No? It was confirmed to be a bug in systemd and is fixed in main.

https://github.com/systemd/systemd/issues/27821
