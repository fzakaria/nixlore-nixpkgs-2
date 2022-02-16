From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wine64: improve Darwin support
Date: Wed, 16 Feb 2022 13:08:13 +0000
Message-ID: <160256.c1041474208@nixpkgs.nixlore.dev>
In-Reply-To: <160256@nixpkgs.nixlore.dev>
References: <160256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160256#issuecomment-1041474208
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 160256` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 
> 3 packages failed to build:
> 4 packages built:

Pretty sure these failures are due to gst_all_1.gst-plugins-bad failing to build on Darwin currently. That’s fixed in #160252.
