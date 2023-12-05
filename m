From: "ptman" <ptman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kind of strange that autorandr is not configured to run on startup
Date: Tue, 05 Dec 2023 07:40:02 +0000
Message-ID: <247434.c1840166136@nixpkgs.nixlore.dev>
In-Reply-To: <247434@nixpkgs.nixlore.dev>
References: <247434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247434#issuecomment-1840166136
X-GitHub-Login: ptman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's enabled by udev rules and systemd sleep target: https://github.com/NixOS/nixpkgs/blob/f38338ad11b408cfdb2403e36feb21f6ef78b05d/nixos/modules/services/misc/autorandr.nix#L329
