From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-containers: use SIGTERM to stop containers
Date: Fri, 30 Apr 2021 17:24:24 +0000
Message-ID: <121021.c830244465@nixpkgs.nixlore.dev>
In-Reply-To: <121021@nixpkgs.nixlore.dev>
References: <121021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121021#issuecomment-830244465
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. SIGRTMIN+3 handling is indeed something we want when we run systems inside the nspawn container.
