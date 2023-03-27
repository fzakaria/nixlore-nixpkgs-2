From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envoy: 1.25.1 -> 1.25.3
Date: Mon, 27 Mar 2023 07:45:35 +0000
Message-ID: <223069.c1484661131@nixpkgs.nixlore.dev>
In-Reply-To: <223069@nixpkgs.nixlore.dev>
References: <223069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223069#issuecomment-1484661131
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully completed `nix-build -A envoy -A envoy.tests` on `x86_64-linux`. For the CI, however, I always run into a hash mismatch for the FOD. I'm puzzled; maybe you have an idea @lukegb?
