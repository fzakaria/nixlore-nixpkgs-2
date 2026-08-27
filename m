From: "nealfennimore" <nealfennimore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Thu, 27 Aug 2026 18:17:01 +0000
Message-ID: <230623.c5443369840@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-5443369840
X-GitHub-Login: nealfennimore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up getting this working on my local system with the latest agent version 4.14.7: https://github.com/nealfennimore/wazuh-agent-nixos. 

[Most of the modules are working](https://github.com/nealfennimore/wazuh-agent-nixos/blob/main/docs/implementation-status.md) except a few and I'm running against the wazuh integration tests. I have it running now against my server and most functionality appears to be there, though I'm sure there's some items missed. The systemd units are hardened and most of the `/var/ossec` directories are now linked to the nix store as needed.

If someone wants to help get this packaged for nixpkgs - be my guest.
