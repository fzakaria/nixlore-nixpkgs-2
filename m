From: "rollschild" <rollschild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild failed switching to unstable-channel
Date: Fri, 07 May 2021 03:15:05 +0000
Message-ID: <121947.c834031516@nixpkgs.nixlore.dev>
In-Reply-To: <121947@nixpkgs.nixlore.dev>
References: <121947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121947#issuecomment-834031516
X-GitHub-Login: rollschild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I solved this myself. It turned out #35020 is useful. I did a `$ sudo nix-store --verify --check-contents --repair ` and it solved the issue.
