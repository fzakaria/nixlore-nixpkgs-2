From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rewrite raspberrypi-builder.sh based on extlinux
Date: Wed, 02 Sep 2020 12:20:50 +0000
Message-ID: <91295.c685696238@nixpkgs.nixlore.dev>
In-Reply-To: <91295@nixpkgs.nixlore.dev>
References: <91295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91295#issuecomment-685696238
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to re-test this patch, this time changing strategy: I'm now cross-compiling the needed dependencies and then copy them to the Raspberry Pi 4. However, I'm encountering some problems I elaborate in the main Raspberry Pi 4 support thread: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-685695090

@jbaum98  It might be easier if you'd just disable shellcheck for now.
