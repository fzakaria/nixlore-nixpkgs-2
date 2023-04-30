From: "tensor5" <tensor5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable Nextcloud notify push daemon
Date: Sun, 30 Apr 2023 15:52:13 +0000
Message-ID: <224258.c1529058651@nixpkgs.nixlore.dev>
In-Reply-To: <224258@nixpkgs.nixlore.dev>
References: <224258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224258#issuecomment-1529058651
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000, do you have the `dbpassword' => nix_read_secret(` line in your `override.config.php`? I think the reason is because I'm using an external DB and S3 storage.

https://github.com/NixOS/nixpkgs/blob/937a9d1ee7b1351d8c55fff6611a8edf6e7c1c37/nixos/modules/services/web-apps/nextcloud.nix#L764
https://github.com/NixOS/nixpkgs/blob/937a9d1ee7b1351d8c55fff6611a8edf6e7c1c37/nixos/modules/services/web-apps/nextcloud.nix#L795
