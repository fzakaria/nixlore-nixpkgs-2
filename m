From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: add pkgs.pulseaudio to pipewire-pulse user unit path
Date: Wed, 15 Jun 2022 10:58:17 +0000
Message-ID: <173160.c1156324140@nixpkgs.nixlore.dev>
In-Reply-To: <173160@nixpkgs.nixlore.dev>
References: <173160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173160#issuecomment-1156324140
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK the pipewire-pulse config file doesn't really need to exist when pulse support is not enabled so I'm okay with only creating it conditionally.
