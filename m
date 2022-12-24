From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable 4.2 fails to build with nixpkg version of lensfun 0.3.95
Date: Sat, 24 Dec 2022 22:08:09 +0000
Message-ID: <207610.c1364589337@nixpkgs.nixlore.dev>
In-Reply-To: <207610@nixpkgs.nixlore.dev>
References: <207610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207610#issuecomment-1364589337
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update from 0.3.2 to 0.3.95 was included in ac91e6ae04ac014184bac9f29c0ceed4442c46c4, which links to https://github.com/NixOS/nixpkgs/pull/43754.

And https://github.com/NixOS/nixpkgs/pull/43754#issuecomment-887929942 already mentioned this shouldn't have happened (as it was a prerelease which wasn't flagged appropriately in repology) but there apparently never was a revert of that bump.

I think it'd make sense to change lensfun to 0.3.3, which is "their latest stable release", so https://github.com/NixOS/nixpkgs/pull/207531 looks like the right call to me.
