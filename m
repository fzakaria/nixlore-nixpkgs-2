From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Fri, 06 Oct 2023 16:57:12 +0000
Message-ID: <259039.c1751109761@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1751109761
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's nixos-**unstable**

Ah, OK. I had understood the first sentence in the PR description

> This mitigates [CVE-2023-4911](https://github.com/advisories/GHSA-m77w-6vjw-wh2f), crucially without a mass-rebuild.

at that a plan would be to roll this out also to stable users (thus "without a mass-rebuild").

> [gnu.org/software/libc/manual/html_node/Memory-Allocation-Tunables.html](https://www.gnu.org/software/libc/manual/html_node/Memory-Allocation-Tunables.html) describes every single one of these environment variable aliases as "superseded" by the tunables.

@edef1c Thanks!
