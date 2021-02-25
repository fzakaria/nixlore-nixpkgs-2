From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules-closure: unconditionally create version dir
Date: Thu, 25 Feb 2021 10:02:29 +0000
Message-ID: <114336.c785774217@nixpkgs.nixlore.dev>
In-Reply-To: <114336@nixpkgs.nixlore.dev>
References: <114336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114336#issuecomment-785774217
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah never mind, I was confused.. this is the one for the initrd, which will not be linked in toplevel
**edit**: actually it *is* linked in toplevel, but the aggregation of modules happening for initrd will drop the version attribute..
