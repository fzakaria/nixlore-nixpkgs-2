From: "jkozak" <jkozak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify that nixos-rebuild's --target-host doesn't cause cross compilation
Date: Tue, 05 Apr 2022 10:15:28 +0000
Message-ID: <166838.c1088521476@nixpkgs.nixlore.dev>
In-Reply-To: <166838@nixpkgs.nixlore.dev>
References: <166838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166838#issuecomment-1088521476
X-GitHub-Login: jkozak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!  I have inserted such a section and this almost works now, except that the cross-compile fails on `nghttp2` with `ld` failing on missing `-lz`, which I'll investigate separately.  

A caveat in the docs would be nice, as would be a warning at some point that an attempt is being made to install an unworkable config.
