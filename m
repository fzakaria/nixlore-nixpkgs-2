From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-image: Disable O_DIRECT to fix assert when writing to tmpfs
Date: Mon, 01 May 2023 15:55:51 +0000
Message-ID: <229313.c1529862087@nixpkgs.nixlore.dev>
In-Reply-To: <229313@nixpkgs.nixlore.dev>
References: <229313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229313#issuecomment-1529862087
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please open an issue upstream (QEMU or whatever) and ideally link it here, they should try O_DIRECT and if they have EINVAL, they should not go to O_DIRECT.
But the situation is suboptimal.
