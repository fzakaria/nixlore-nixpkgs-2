From: "BKSalman" <BKSalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv: Undefined reference when linking simple libmpv example
Date: Thu, 23 Mar 2023 00:09:56 +0000
Message-ID: <222543.c1480410735@nixpkgs.nixlore.dev>
In-Reply-To: <222543@nixpkgs.nixlore.dev>
References: <222543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222543#issuecomment-1480410735
X-GitHub-Login: BKSalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that I was mixing 2 different channels (unstable, and 22.11 channel) which caused ``libmpv`` (or one of its dependencies) to be compiled with a different libstdc++ version than the one used when compiling the libmpv example


thanks to @TommyLuco for guiding me :)
