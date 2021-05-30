From: "noahgaertner" <noahgaertner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GLIBC version mismatch in gambit
Date: Sun, 30 May 2021 14:15:32 +0000
Message-ID: <124909.c851007419@nixpkgs.nixlore.dev>
In-Reply-To: <124909@nixpkgs.nixlore.dev>
References: <124909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124909#issuecomment-851007419
X-GitHub-Login: noahgaertner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any `$LD_LIBRARY_PATH` ?


that would be it, still had it set from attempting a manual install. Commented out in ~/.zshrc and it started working. Thanks!
