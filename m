From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop autostart does not work on NixOS
Date: Sat, 04 Dec 2021 05:57:40 +0000
Message-ID: <148551.c985975061@nixpkgs.nixlore.dev>
In-Reply-To: <148551@nixpkgs.nixlore.dev>
References: <148551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148551#issuecomment-985975061
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `makeAutostartItem` instead, example: https://github.com/VergeDX/config-nixpkgs/commit/11d2beb0b0b718676a0ac15bff73f3edd803683c#diff-31229fa992b403d35ed9d8652247285873be74fb3210d541767d0cf74a231371L30
