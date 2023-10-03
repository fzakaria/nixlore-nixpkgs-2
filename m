From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: enable Wayland support
Date: Tue, 03 Oct 2023 09:54:40 +0000
Message-ID: <242009.c1744625628@nixpkgs.nixlore.dev>
In-Reply-To: <242009@nixpkgs.nixlore.dev>
References: <242009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242009#issuecomment-1744625628
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I think I like the state of things now. I've cherry-picked the major fixes that _should_ allow running other compositors should you want to, but the module only supports Weston, to match upstream.
