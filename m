From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Wed, 02 Mar 2022 15:11:21 +0000
Message-ID: <157056.r897714264@nixpkgs.nixlore.dev>
In-Reply-To: <157056@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#pullrequestreview-897714264
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I agree with @edolstra and @Ericson2314's intent. In a perfect world, their argument would block this change, but in our messy one, we have to deal with stuff like [incompatibilities](https://github.com/nix-community/home-manager/pull/2371/files#diff-1bba468fa864734bfd337eafe284d45505d6253da4cebfb85259173a43368589R10-R12) between nixpkgs versions and potentially other use cases. `lib.extend` already [exists](https://github.com/NixOS/nixpkgs/pull/38522) and [continues to exist](https://github.com/NixOS/nixpkgs/pull/149881#issuecomment-990058439) for such reasons. Just that it shouldn't be the preferred choice, doesn't mean that it should be crippled.

Reviewed-by: roberth <roberth@users.noreply.github.com>
