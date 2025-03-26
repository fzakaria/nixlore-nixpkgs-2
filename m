From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching paths from cache.nixos.org can get 'stuck'
Date: Wed, 26 Mar 2025 05:04:39 +0000
Message-ID: <160289.c2753252731@nixpkgs.nixlore.dev>
In-Reply-To: <160289@nixpkgs.nixlore.dev>
References: <160289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160289#issuecomment-2753252731
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just had this today. It seemed to be a stuck `nix-store` process as well. In my case by `hdyra`. Reboot hadn't solved the issue, probably because `hydra` gut stuck instantly after reboot again. Stopping my `hydra` instance killed the process and my normal build continued
