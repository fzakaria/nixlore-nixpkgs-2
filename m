From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender-hip: add blender with hip support
Date: Thu, 25 Aug 2022 08:19:42 +0000
Message-ID: <187241.c1226936407@nixpkgs.nixlore.dev>
In-Reply-To: <187241@nixpkgs.nixlore.dev>
References: <187241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187241#issuecomment-1226936407
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much for your work on this @Flakebi :heart:
I just got an RDNA2 GPU, namely an RX 6600XT, and was very much looking forward to using it with Blender Cycles.

I tested your changes and they worked without any issues. Both my CPU and my GPU now show up in the HIP tab and render times were cut down significantly.

The [monk](https://download.blender.org/demo/cycles/lone-monk_cycles_and_exposure-node_demo.blend) demo from Blender rendered in just over ten minutes on default settings using the RX 6600XT with HIP, compared to close to about 1h30m with my hexa-core Ryzen 3600X.

https://user-images.githubusercontent.com/39650930/186611920-5b38930c-ab5c-4958-869d-a827b811ba2b.png https://user-images.githubusercontent.com/39650930/186611901-fa527aa3-133f-406c-a5fb-6303c71a1e99.png

Thanks again for contributing to making NixOS once more the perfect power-user Linux distribution (at least for me) :clap:
