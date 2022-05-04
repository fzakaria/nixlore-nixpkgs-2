From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: gpu rasterization and hardware acceleration broken
Date: Wed, 04 May 2022 06:45:02 +0000
Message-ID: <137232.c1116978999@nixpkgs.nixlore.dev>
In-Reply-To: <137232@nixpkgs.nixlore.dev>
References: <137232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137232#issuecomment-1116978999
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexjp interesting, for me it works without that `libGL` – I've just ran some shaders from shadertoy and they are accelerated by the GPU. Is the difference in your case the `Direct Rendering Display Compositor` in `about://gpu` being enabled? Because I've just noticed it's `Disabled` for me, I must've mistaken it for raw draw ~~"
