From: "MrRacoon" <MrRacoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken link `getty.target.wants/autovt@tty1.service` breaks terraform
Date: Tue, 09 Nov 2021 00:48:28 +0000
Message-ID: <145119.c963710399@nixpkgs.nixlore.dev>
In-Reply-To: <145119@nixpkgs.nixlore.dev>
References: <145119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145119#issuecomment-963710399
X-GitHub-Login: MrRacoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this seems to be more of an issue with either terraform/scalr, as updating the link in the store, manually, leads to a new unrelated symlink issue, as if the thing is crawling all of the /nix/store for broken symlinks
