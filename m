From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ferretdb: init
Date: Fri, 13 Oct 2023 09:06:20 +0000
Message-ID: <231138.c1761175245@nixpkgs.nixlore.dev>
In-Reply-To: <231138@nixpkgs.nixlore.dev>
References: <231138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231138#issuecomment-1761175245
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how I feel about this running with the user `ferretdb`. I would prefer using `DynamicUser` but it would make it harder to configure the `postgresql` handler with unix authentification without having to change the configuration of the systemd unit. If anyone has a better idea I'd be interested.
