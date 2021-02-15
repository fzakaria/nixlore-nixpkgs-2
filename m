From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Automatically update nodePackages
Date: Mon, 15 Feb 2021 00:22:52 +0000
Message-ID: <112831.c778869104@nixpkgs.nixlore.dev>
In-Reply-To: <112831@nixpkgs.nixlore.dev>
References: <112831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112831#issuecomment-778869104
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, a crazy idea.

What about keeping each package in a separate directory (with the same layout as the current directory). Or maybe groups of packages that belong together.
That way packages or group of packages could be updated and added independently.
In the top directory we could reference the packages from their directory.
@svanderburg maybe you have an opinion on this?

Let me know if it doesn't make sense.
