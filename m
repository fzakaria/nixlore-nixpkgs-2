From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incomplete documentation for "build-vm" options (can be used only inside "virtualisation.vmVariant")
Date: Tue, 18 Jun 2024 00:17:08 +0000
Message-ID: <196755.c2174670165@nixpkgs.nixlore.dev>
In-Reply-To: <196755@nixpkgs.nixlore.dev>
References: <196755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196755#issuecomment-2174670165
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue should probably be closed in favour of https://github.com/NixOS/nixpkgs/issues/59219
For anyone ending up here, rn the build-vm options can be changed with:
virtualisation.vmVariant.virtualisation.<options>
virtualisation.vmVariantWithBootLoader.<options>
as very well explained by @NiklasGollenstede in [the above issue](https://github.com/NixOS/nixpkgs/issues/59219#issuecomment-1380705305)
