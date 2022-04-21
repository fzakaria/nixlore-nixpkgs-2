From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit: enable build on aarch64-linux for versions 11.0+
Date: Thu, 21 Apr 2022 20:53:03 +0000
Message-ID: <158350.c1105748473@nixpkgs.nixlore.dev>
In-Reply-To: <158350@nixpkgs.nixlore.dev>
References: <158350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158350#issuecomment-1105748473
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the `linux-sbsa` attributes in those `redistrib[version].json` files would be for `aarch64-linux`.
Sadly it looks like my hardware (Jetson Nano) won't be supported with  those 11.x builds anyways.

Maybe someone with supported hardware will pick this topic back up in the future.
