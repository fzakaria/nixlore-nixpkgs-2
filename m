From: "fernsehmuell" <fernsehmuell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostmux: init at 1.4.0
Date: Sun, 06 Aug 2023 10:33:15 +0000
Message-ID: <247328.c1666808020@nixpkgs.nixlore.dev>
In-Reply-To: <247328@nixpkgs.nixlore.dev>
References: <247328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247328#issuecomment-1666808020
X-GitHub-Login: fernsehmuell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@antonmosich Thanks for your time and review!
I assumed that "buildInputs = [ tmux openssh ]" solves the problem that ssh + tmux are found, do i really have to patch the shell script? I added a substituteInPlace block to do it. Maybe the author should define a TMUX_CMD like he did for SSH.
I added it to all-packages.nix and also added meta.mainProgram.
