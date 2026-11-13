From: "rodrada" <rodrada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: fail to start peers due dns resolution failure
Date: Fri, 13 Nov 2026 17:15:59 +0000
Message-ID: <260402.c6859880311@nixpkgs.nixlore.dev>
In-Reply-To: <260402@nixpkgs.nixlore.dev>
References: <260402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260402#issuecomment-6859880311
X-GitHub-Login: rodrada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this is still an issue, and moreover, it happens even with a completely different network stack. I'm running `iwd` + `NetworkManager` + `wg-quick`, no `dhcpcd`, and I'm getting the same error as @ryan27996. Admittedly, his workaround works, but it's not very elegant.

Is there any way to help move this issue forward?
