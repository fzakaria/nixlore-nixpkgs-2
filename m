From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: add option "restrictNetwork"
Date: Thu, 12 Jan 2023 17:37:54 +0000
Message-ID: <200225.c1380770069@nixpkgs.nixlore.dev>
In-Reply-To: <200225@nixpkgs.nixlore.dev>
References: <200225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200225#issuecomment-1380770069
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What would be the correct way to run this on the host?
> 
> Anything that works I'd say. `os.system()` or spawning the thing in a separate thread.
> I don't think we need a special method for this. cc @tfc

I second that. We don't need extra code for that.
