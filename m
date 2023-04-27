From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doas: add options for sudo shim
Date: Thu, 27 Apr 2023 10:50:57 +0000
Message-ID: <228387.c1525462102@nixpkgs.nixlore.dev>
In-Reply-To: <228387@nixpkgs.nixlore.dev>
References: <228387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228387#issuecomment-1525462102
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I removed `lib.` due to global `with lib;`. I did it for the sake of consistency, since most of the functions weren't using `lib.` anyway.
I now noticed that global `with lib;` is considered an antipattern, however I don't think there are consensus on this topic, or I didn't find it. So I can either keep it the way it is, revert it to an inconsistent state, or remove global `with lib;` in a separate commit. Not sure which one is better due to lack of consensus.
