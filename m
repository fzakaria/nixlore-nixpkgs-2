From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcb2gcode: enableParallelBuilding = true
Date: Sun, 19 Jun 2022 07:04:37 +0000
Message-ID: <172171.c1159634590@nixpkgs.nixlore.dev>
In-Reply-To: <172171@nixpkgs.nixlore.dev>
References: <172171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172171#issuecomment-1159634590
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > build failure on linux
> 
> [really?](https://github.com/NixOS/nixpkgs/pull/172171/checks?check_run_id=6426942644)
> 
> I see "All checks have passed 5 skipped, 22 successful, and 1 neutral checks".
> 
> Does the github web UI show you something different?

The neutral is the one that failed

https://github.com/NixOS/nixpkgs/pull/172171/checks?check_run_id=6351245691

The build succeeded one time and not the other so the build is not parallel friendly
