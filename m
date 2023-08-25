From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libhelium
Date: Fri, 25 Aug 2023 07:55:19 +0000
Message-ID: <250997.c1692931312@nixpkgs.nixlore.dev>
In-Reply-To: <250997@nixpkgs.nixlore.dev>
References: <250997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250997#issuecomment-1692931312
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far, that fixes the build issue with libbismuth, and the demo app works just fine. But now there's another roadblock, @bobby285271. It's about the theming. I've added the tau-helium-gtk-theme in the `buildInputs` in libhelium, and I was expecting that `gappsWrapperArgs` would work the fine if I add libhelium as a `buildInputs` dependency for `skiff-desktop`. But I'm forced to use `tau-helium-gtk-theme` again?
