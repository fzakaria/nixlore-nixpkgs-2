From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Wed, 15 Jun 2022 13:31:52 +0000
Message-ID: <176152.c1156478338@nixpkgs.nixlore.dev>
In-Reply-To: <176152@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#issuecomment-1156478338
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mmlb I don't know why bintools wrapper uses two different names either. Do you, @thefloweringash?

Are we looking at extra "ld" in "add-local-**ld**flags-before.sh" that's not in "add-flags.sh"? If I was the one that introduced those (and history seems to indicate it was), then it was just an oversight.
