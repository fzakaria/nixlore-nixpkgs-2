From: "Rakagami" <Rakagami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creating a venv environment within a python application with a shell.nix "freezes" the nix environment
Date: Fri, 16 Dec 2022 08:50:50 +0000
Message-ID: <206360.c1354404409@nixpkgs.nixlore.dev>
In-Reply-To: <206360@nixpkgs.nixlore.dev>
References: <206360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206360#issuecomment-1354404409
X-GitHub-Login: Rakagami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell` does execute the right example if I execute `pip install .` inside the venv environment again. But deleting `.venv`, the location of the prebuilt package, will still cause the nix-shell command to not execute the right `example` command on subsequent changes to the source.
