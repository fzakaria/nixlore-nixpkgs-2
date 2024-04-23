From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlc: DLNA/uPnP client doesn't work or detect anything
Date: Tue, 23 Apr 2024 09:35:55 +0000
Message-ID: <211419.c2071855091@nixpkgs.nixlore.dev>
In-Reply-To: <211419@nixpkgs.nixlore.dev>
References: <211419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211419#issuecomment-2071855091
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deleting docker0 interface and removing wifi kernel module (both device were listed *before* ethernet card) seems to make the upnp discovery work through ethernet, so at least this validates the diagnostic of the vlc issue.

I guess one way to workaround this would somehow to change the orders of the network interfaces (dunno how to do that though).
