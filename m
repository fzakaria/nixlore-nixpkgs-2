From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-sachet: init at 0.3.1
Date: Thu, 15 Jul 2021 16:31:22 +0000
Message-ID: <129753.r707591700@nixpkgs.nixlore.dev>
In-Reply-To: <129753@nixpkgs.nixlore.dev>
References: <129753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129753#pullrequestreview-707591700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you re-use the default export options?

https://github.com/NixOS/nixpkgs/blob/53ca0b16646ae358e37c396f6c5f8955977002c1/nixos/modules/services/monitoring/prometheus/exporters.nix#L51

https://github.com/NixOS/nixpkgs/blob/53ca0b16646ae358e37c396f6c5f8955977002c1/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix
