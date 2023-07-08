From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: enable Wayland support
Date: Sat, 08 Jul 2023 14:38:57 +0000
Message-ID: <242009.c1627357002@nixpkgs.nixlore.dev>
In-Reply-To: <242009@nixpkgs.nixlore.dev>
References: <242009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242009#issuecomment-1627357002
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should just wrap the greeter with layer-shell-qt, it's a tiny closure size change and it saves a lot of, well, this.

That's basically what adding it to `buildInputs` does, right?
