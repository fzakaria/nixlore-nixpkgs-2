From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update macOS SDK
Date: Fri, 08 Oct 2021 15:50:34 +0000
Message-ID: <101229.c938747052@nixpkgs.nixlore.dev>
In-Reply-To: <101229@nixpkgs.nixlore.dev>
References: <101229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101229#issuecomment-938747052
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danderson We're currently in an unfortunate position, Apple doesn't publish all sources to be able to compile SDK anymore, nor do they publish any documentation.

@toonn has been working on reverse-engineering the build process and it's a slow process, so he'll opt for binary blobs to unblock this work and speed up the SDK bump.

See https://opencollective.com/nix-macos/updates for the funding campaign of this work.
