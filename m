From: "supersven" <supersven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MIPS cross GCC fails to build
Date: Fri, 20 Nov 2020 07:18:16 +0000
Message-ID: <103959.c730956465@nixpkgs.nixlore.dev>
In-Reply-To: <103959@nixpkgs.nixlore.dev>
References: <103959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103959#issuecomment-730956465
X-GitHub-Login: supersven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this issue is really related to the `binutils` version. My mistake in my previous attempt was that I forgot to update the hash of the `binutils` source package.

Unfortunate there's now another error: https://gist.github.com/supersven/3c55d054baf800ee0e4bd8f2910965ba

I commented out some patches, because some didn't apply to the newer `binutils` version.  Have to check if that relates somehow.
