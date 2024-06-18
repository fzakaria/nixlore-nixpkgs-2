From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: OpenAL fails to initialize, no audio in-game
Date: Tue, 18 Jun 2024 20:24:05 +0000
Message-ID: <206378.c2176906384@nixpkgs.nixlore.dev>
In-Reply-To: <206378@nixpkgs.nixlore.dev>
References: <206378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206378#issuecomment-2176906384
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TornaxO7 I suspect the issue here is that the Java version you're using links to a different version of OSS than alsa-oss does? Although I can't be certain about that. Try updating both alsa-oss and your Java install in your environment and making sure they're installed from the same channel or nixpkgs flake source. Nixpkgs should have them both pinned to the same version if they're installed from the same snapshot.
