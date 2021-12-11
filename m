From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Sat, 11 Dec 2021 23:01:45 +0000
Message-ID: <148541.c991801440@nixpkgs.nixlore.dev>
In-Reply-To: <148541@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#issuecomment-991801440
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Service is now smoothly running on my pi, out of the box. I'm unsure why aarch64 has different dependencies (any other dotnet package in nix just works) (maybe that's something @justarchi knows something about 😅 ), but I'm glad it works now.
I've also added a new option, to configure the IPC interface.
