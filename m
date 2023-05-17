From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan disabled in chromium: Couldn't open libvulkan.so.1
Date: Wed, 17 May 2023 13:43:58 +0000
Message-ID: <150398.c1551426190@nixpkgs.nixlore.dev>
In-Reply-To: <150398@nixpkgs.nixlore.dev>
References: <150398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150398#issuecomment-1551426190
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an upstream issue at this point, due to there being no Vulkan support on Wayland/Ozone:

https://bugs.chromium.org/p/chromium/issues/detail?id=848385

https://bugs.chromium.org/p/chromium/issues/detail?id=1134001
