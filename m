From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv.composeAndroidPackages: failed to build ndk 23.0.7272597-rc3
Date: Tue, 06 Jul 2021 15:36:04 +0000
Message-ID: <126910.c874866099@nixpkgs.nixlore.dev>
In-Reply-To: <126910@nixpkgs.nixlore.dev>
References: <126910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126910#issuecomment-874866099
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@berberman It's probably due to the "side by side" NDK which is Google's new default distribution model. It used to be one NDK per Android environment, not anymore. ~~Weird that they're distributing them that way.~~ Actually, the old (non side by side) version is marked as obsolete. I'll do a PR to fix this.
