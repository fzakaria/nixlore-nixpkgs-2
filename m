From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-ndk: allow -no-pie
Date: Mon, 20 Feb 2023 00:02:54 +0000
Message-ID: <216956.c1436138456@nixpkgs.nixlore.dev>
In-Reply-To: <216956@nixpkgs.nixlore.dev>
References: <216956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216956#issuecomment-1436138456
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine with this for a temporary fix, though I have https://github.com/NixOS/nixpkgs/pull/211799 open which allows us to use hardeningEnable/hardeningDisable, rather than a (somewhat) hacky bash command that detects if we're passing `-shared` or not
