From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: make graphical grub configurable
Date: Fri, 23 Jun 2023 15:17:33 +0000
Message-ID: <239393.r1495350908@nixpkgs.nixlore.dev>
In-Reply-To: <239393@nixpkgs.nixlore.dev>
References: <239393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239393#pullrequestreview-1495350908
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

In particular, this fixes GPD MicroPC and GPD Win 3 which crash when GRUB uses graphical mode in the NixOS installer. The evidence there is that if you boot NixOS 20.09 (which doesn't use grub graphical mode), it will not crash, but when using NixOS 23.05 for example, it will crash due to graphical mode.

Reviewed-by: MatthewCroughan <MatthewCroughan@users.noreply.github.com>
