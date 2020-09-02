From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oci-seccomp-bpf-hook: move to linuxPackages
Date: Wed, 02 Sep 2020 07:31:02 +0000
Message-ID: <96892.c685410734@nixpkgs.nixlore.dev>
In-Reply-To: <96892@nixpkgs.nixlore.dev>
References: <96892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96892#issuecomment-685410734
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @saschagrunert Does this have a minimum kernel version that we need to set?

I think so, but I'm not sure which one exactly. For sake of security we could go with the current NixOS 20.03 default. This one should at least work.
