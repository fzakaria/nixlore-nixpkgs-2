From: "ovlach" <ovlach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: OrcaSlicer
Date: Sun, 23 Jul 2023 22:53:20 +0000
Message-ID: <239390.c1646981169@nixpkgs.nixlore.dev>
In-Reply-To: <239390@nixpkgs.nixlore.dev>
References: <239390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239390#issuecomment-1646981169
X-GitHub-Login: ovlach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Wulfsta Can you try-it again (nix run github:ovlach/nix-orca-slicer#orca-slicer --refresh) --  without update flake. I have added a fix from related issue.

I suspect this is an issue with cereal, but am unsure?
Yes, seems it's broken on some version of nixpkgs (i will investigate-it in future, but now runs with locked flake)...
