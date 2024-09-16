From: "Naitrate" <Naitrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Mon, 16 Sep 2024 01:07:03 +0000
Message-ID: <124963.c2351879996@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-2351879996
X-GitHub-Login: Naitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's great and all but we (NixOS or the community) can't distribute Unreal rebuilt because of the engine license. And I don't like the idea of rebuilding it when it's already built for linux somewhere we can pick with just a download link ? Ofc there's the LD issues but that can be handled.

I wonder if this can be approached similarly to how CISCO's Packet Tracer is in the Nix package manager. It still technically requires the debian package for it to be downloaded from the website and referenced, and I'd imagine that maybe something similar could be done with Unreal's engine binaries (Although I'd imagine subsequent engine versions, which are regular, would present issues).
