From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvpx fails to cross-compile to armv7l-hf-multiplatform
Date: Wed, 05 Jun 2024 14:18:02 +0000
Message-ID: <208746.c2150133833@nixpkgs.nixlore.dev>
In-Reply-To: <208746@nixpkgs.nixlore.dev>
References: <208746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208746#issuecomment-2150133833
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still an issue, and it seems like the fix for armv7l really is as simple as described in this bug report (i.e. change the target flag from "armv7l-linux-gcc" to "armv7-linux-gcc"). @RossComputerGuy if you get a chance to upstream that patch, i'd be happy to test it for cross aarch64-multiplatform and armv7l-hf-multiplatform.
