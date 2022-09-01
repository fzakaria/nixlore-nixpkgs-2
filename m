From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: Add cuda option
Date: Thu, 01 Sep 2022 20:24:43 +0000
Message-ID: <189321.c1234743487@nixpkgs.nixlore.dev>
In-Reply-To: <189321@nixpkgs.nixlore.dev>
References: <189321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189321#issuecomment-1234743487
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change would likely make it obsolete if it already adds the OpenGL path. However, there might be non-NixOS use cases which still need RUNPATH to contain cuda.

I'm not sure I follow... How would this use case be obviated in the situation that *-bin package relies on a CUDA version different from what the user has selected for their global install?
