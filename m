From: "portothree" <portothree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Microsoft Intune
Date: Tue, 19 Sep 2023 20:20:56 +0000
Message-ID: <221628.c1726413959@nixpkgs.nixlore.dev>
In-Reply-To: <221628@nixpkgs.nixlore.dev>
References: <221628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221628#issuecomment-1726413959
X-GitHub-Login: portothree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for disappearing a while I was waiting for https://msrc.microsoft.com/update-guide/vulnerability/CVE-2023-36736 to come out, then someone 5 months slipped by on me.
> 
> Rebased and updated the versions of everything. I have been using it successfully myself over that time.

Awesome work on this!
How are you using this? I have tried adding `github:rhysmdnz/nixpkgs/intune` as my `nixpkgs` input url in a flake for my NixOS configuration and `services.intune.enable = true` gives me an error that `intune` does not exist. Do you mind to share your setup please?
