From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrosimple: init at 2.7.0
Date: Wed, 12 Apr 2023 16:42:24 +0000
Message-ID: <223712.c1505594001@nixpkgs.nixlore.dev>
In-Reply-To: <223712@nixpkgs.nixlore.dev>
References: <223712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223712#issuecomment-1505594001
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyrosimple 2.7.1 requires a higher version of python-daemon than currently available in nixpkgs, which is 2.3.0.
```
       > ERROR: Could not find a version that satisfies the requirement python-daemon<4.0.0,>=3.0.1 (from pyrosimple) (from versions: none)
       > ERROR: No matching distribution found for python-daemon<4.0.0,>=3.0.1
       > 
       For full logs, run 'nix log /nix/store/pdynw24wah69c04wjdg7wf53avq4qs1j-python3.10-pyrosimple-2.7.1.drv'.
```
