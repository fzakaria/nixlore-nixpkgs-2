From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/netboot: repair testing
Date: Thu, 25 Jan 2024 01:39:01 +0000
Message-ID: <228346.c1909204098@nixpkgs.nixlore.dev>
In-Reply-To: <228346@nixpkgs.nixlore.dev>
References: <228346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228346#issuecomment-1909204098
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So really: [`8321fc6` (#228346)](https://github.com/NixOS/nixpkgs/pull/228346/commits/8321fc60d2693df69ff4c3a51563eafa6f342a26) is a commit that should be three:

- modernize the boot test
- force link the channel or fail at boot
- enable fine-grained override of each filesystem if they are not completely swapped <- this one, @nikstur, is the one I guess we need to discuss.

Next commits, AFAIK, are pretty much uncontroversial, right?
