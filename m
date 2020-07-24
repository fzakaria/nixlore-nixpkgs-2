From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openhantek6022: init at 3.1.1
Date: Fri, 24 Jul 2020 06:04:17 +0000
Message-ID: <93613.c663361850@nixpkgs.nixlore.dev>
In-Reply-To: <93613@nixpkgs.nixlore.dev>
References: <93613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93613#issuecomment-663361850
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you point me where to look for the problem?

`libusb` is an alias for `libusb1` and the use of aliases is not permitted. So if you replace each occurrence of `libusb` in your derivation by `libusb1`, that should fix it.
