From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-teleport: init at 0.6.5
Date: Sun, 02 Apr 2023 19:34:57 +0000
Message-ID: <223953.c1493422353@nixpkgs.nixlore.dev>
In-Reply-To: <223953@nixpkgs.nixlore.dev>
References: <223953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223953#issuecomment-1493422353
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So a random thought I just had; Would it be possible to have an `openFirewall` option in this? There's no predefined port but one can specify one, and you need to open the firewall for it to work.

The `openFirewall` and `port` options are usually provided in a NixOS module, not a package. I think you can use the standard [`firewall`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/networking/firewall.nix) module to [punch a hole](https://nixos.wiki/wiki/Firewall) for this specific program.
