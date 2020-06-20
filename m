From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Mesa drivers break with patchelf 0.11
Date: Sat, 20 Jun 2020 11:27:24 +0000
Message-ID: <91145.c646982752@nixpkgs.nixlore.dev>
In-Reply-To: <91145@nixpkgs.nixlore.dev>
References: <91145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91145#issuecomment-646982752
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's only for drivers that have shader caching enabled, since that's the feature which reads build-id from the .so.

Unfortunately that includes all Intel iGPUs as far as I can tell.
