From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/home-assistant: NixOS is an unsupported installation method
Date: Tue, 15 Jun 2021 13:33:44 +0000
Message-ID: <126895.c861502393@nixpkgs.nixlore.dev>
In-Reply-To: <126895@nixpkgs.nixlore.dev>
References: <126895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126895#issuecomment-861502393
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also added a section concerning how to run the (downstream-supported) Home Assistant version from NixOS unstable. https://nixos.wiki/wiki/Home_Assistant#Running_a_recent_version_using_an_overlay

And squashed a bug in our dependency evaluation that would make it not consider overwritten package versions.
