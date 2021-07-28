From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.apple_sdk.sdk doesn't exist on aarch64
Date: Wed, 28 Jul 2021 13:57:41 +0000
Message-ID: <131791.c888331131@nixpkgs.nixlore.dev>
In-Reply-To: <131791@nixpkgs.nixlore.dev>
References: <131791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131791#issuecomment-888331131
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general the sdk is not meant to be used outside of the darwin packages. For an extra library that's required by a package, we can make this into a proper part of the interface (like in #116528). Though in this case the solution isn't quite as obvious, since the plucked header doesn't seem to correspond to a particular library.
