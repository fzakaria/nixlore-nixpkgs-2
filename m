From: "brokenpylons" <brokenpylons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Thu, 09 May 2024 15:17:45 +0000
Message-ID: <243448.c2102867514@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2102867514
X-GitHub-Login: brokenpylons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant unsustainable in a sense that constant effort is required for the package to work. If flutter team decides to change how the build works there is a chance you will need to fix it again. 

> These are binaries, you'd need fhs env or to patch them at runtime. This is always annoying to deal with and brings annoying issues.

I wasn't aware of this, that's unfortunate. I assumed it was just files required for the build.

>  Android as well

I attempted that as well. I got it to build, but the apk wasn't reproducible. Did you manage to solve this?
