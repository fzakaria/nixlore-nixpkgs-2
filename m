From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.torch: "unbundle" git submodules
Date: Tue, 09 Apr 2024 16:53:02 +0000
Message-ID: <239211.c2045657318@nixpkgs.nixlore.dev>
In-Reply-To: <239211@nixpkgs.nixlore.dev>
References: <239211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239211#issuecomment-2045657318
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU, Guix-HPC has patched pytorch enough to disentangle the submodules:

- https://lists.gnu.org/archive/html/guix-devel/2024-03/msg00242.html
- https://issues.guix.gnu.org/69591
- https://hpc.guix.info/blog/2021/09/whats-in-a-package/

---


EDIT: @ConnorBaker I updated the description to reflect the fact that unvendoring is provably feasible
