From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{Unstable,Staging}: 8.3 -> 8.5
Date: Mon, 03 Apr 2023 01:35:47 +0000
Message-ID: <224239.c1493515302@nixpkgs.nixlore.dev>
In-Reply-To: <224239@nixpkgs.nixlore.dev>
References: <224239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224239#issuecomment-1493515302
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` failed on my Linux device (which stopped responding to network requests), so I set up a NixOS VM on my Mac to do the build. It’s using Rosetta for the x86_64-linux stuff, but it’s using QEMU for i686-linux, which is not especially fast building Wine.
