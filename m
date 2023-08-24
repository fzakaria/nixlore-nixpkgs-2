From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel Lockdown is not enabled
Date: Thu, 24 Aug 2023 14:42:17 +0000
Message-ID: <251159.c1691818653@nixpkgs.nixlore.dev>
In-Reply-To: <251159@nixpkgs.nixlore.dev>
References: <251159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251159#issuecomment-1691818653
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kernel lockdown cannot be enabled otherwise it will make the kernels unreproducible, I believe this is documented somewhere, but I cannot find the issue right now.

You would have to find the right trick to make the signing stuff irrelevant and still use kernel lockdown.

In the meantime, this will probably a lot of time to get it right as I don't have a high bandwidth.
