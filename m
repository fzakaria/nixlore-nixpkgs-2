From: "dyaso" <dyaso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Sat, 07 May 2022 00:29:34 +0000
Message-ID: <124963.c1120090215@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-1120090215
X-GitHub-Login: dyaso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, just found out that if one wants to use the handy [send2unreal Blender extension](https://epicgames.github.io/BlenderTools/send2ue/), you have to enable a port for IPC by adding `networking.firewall.allowedUDPPorts = [ 6766 ];` to `configuration.nix`
