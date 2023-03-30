From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Thu, 30 Mar 2023 19:36:02 +0000
Message-ID: <223664.c1490833514@nixpkgs.nixlore.dev>
In-Reply-To: <223664@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#issuecomment-1490833514
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, they should be fixed by https://github.com/NixOS/nixpkgs/pull/219778 which i'm hoping to get merged tomorrow. Maybe that will fix JAX crossed_fingers

As far as I can see, it's a different failure. The one observed in hercules logs is a libstdc++ mismatch on `x86_64-linux` with `cudaSupport=true`. The linked PR addresses aarch64-darwin/M1?
