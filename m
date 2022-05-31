From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config and networkd interact badly with virtual interfaces
Date: Tue, 31 May 2022 17:48:51 +0000
Message-ID: <172107.c1142433602@nixpkgs.nixlore.dev>
In-Reply-To: <172107@nixpkgs.nixlore.dev>
References: <172107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172107#issuecomment-1142433602
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to avoid this by entirely opting out of Tailscale trying to manage system DNS? Personally I've never used (though it seems like `tailscale ip --{4,6} [host]` uses it?).
