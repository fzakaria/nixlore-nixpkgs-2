From: "spacekookie" <spacekookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme service fails at step NAMESPACE spawning
Date: Sun, 08 Nov 2020 11:16:05 +0000
Message-ID: <103121.c723562679@nixpkgs.nixlore.dev>
In-Reply-To: <103121@nixpkgs.nixlore.dev>
References: <103121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103121#issuecomment-723562679
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The certificates already existed. But I think this might have been the first run since switching to the new module.

Edit: I have since gotten working certs again by running the script manually (with some hacks). But the unit is still broken and will fail to renew my certs in the future.
