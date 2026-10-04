From: "eyenx" <eyenx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Sun, 04 Oct 2026 08:04:24 +0000
Message-ID: <230623.c5977944913@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-5977944913
X-GitHub-Login: eyenx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ended up getting this working on my local system with the latest agent version 4.14.7: https://github.com/nealfennimore/wazuh-agent-nixos.
> 
> [Most of the modules are working](https://github.com/nealfennimore/wazuh-agent-nixos/blob/main/docs/implementation-status.md) except a few and I'm running against the wazuh integration tests. I have it running now against my server and most functionality appears to be there, though I'm sure there's some items missed. The systemd units are hardened and most of the `/var/ossec` directories are now linked to the nix store as needed.
> 
> If someone wants to help get this packaged for nixpkgs - be my guest.

worked for me aswell using that flake. Vulnerabilities not showing up tho, I'm checking it out.
