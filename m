From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvino with UHD Graphics 600 error "GPU program build failed!"
Date: Tue, 25 Mar 2025 02:43:06 +0000
Message-ID: <245597.c2749907777@nixpkgs.nixlore.dev>
In-Reply-To: <245597@nixpkgs.nixlore.dev>
References: <245597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245597#issuecomment-2749907777
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Funny thing is, this system was running Ubuntu 20.04 and openvino 2021.3 and the GPU worked fine.

That sounds like Intel dropped support in a newer release. Nothing I can for you I'm afraid.

That being said, I am now running Frigate on a relatively cheap N100 platform and I would recommend upgrading to that. It also comes with AVX2 support, which is required since we switched to the binary tensorflow distribution.
