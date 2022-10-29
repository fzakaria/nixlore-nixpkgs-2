From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binfmt armv7 not working on aarch64 linux on Apple M1 CPU
Date: Sat, 29 Oct 2022 19:04:32 +0000
Message-ID: <171297.c1295939441@nixpkgs.nixlore.dev>
In-Reply-To: <171297@nixpkgs.nixlore.dev>
References: <171297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171297#issuecomment-1295939441
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Majiir issue still exists on 64bit only aarch CPU (without 32bit support). Nixpkgs is incorrectly detecting architecture for arm32. He thinks it is possible to run arm32 program on aarch64 cpu, but is not supported on Apple M1 cpu.
