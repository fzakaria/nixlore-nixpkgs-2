From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opensnitch missing system-fw.json file
Date: Sun, 18 Feb 2024 15:59:05 +0000
Message-ID: <256290.c1951369692@nixpkgs.nixlore.dev>
In-Reply-To: <256290@nixpkgs.nixlore.dev>
References: <256290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256290#issuecomment-1951369692
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Explain this line to me
> 
> ` source = "/etc/nixos/.nixos/.files/asuspc/system-fw.json";`
> 
> My hardware wouldn't be "asus" how do I find the directory for that?

the latest change to the opensnitch module (in unstable) has again a change for deploying the system-fw.json file, see https://github.com/NixOS/nixpkgs/blob/7dfa5ad068902a88b20c16cabdbb534bd6936c38/nixos/modules/services/security/opensnitch.nix#L200
the file comes from the opensnitch package and is linked to /etc/openstnichd/system-fw.json. configuring this file is currently not supported.
what would your use case be?
