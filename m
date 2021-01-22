From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2020.12.2 -> 2021.1.0 (+entourage)
Date: Fri, 22 Jan 2021 16:16:14 +0000
Message-ID: <108602.c765520322@nixpkgs.nixlore.dev>
In-Reply-To: <108602@nixpkgs.nixlore.dev>
References: <108602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108602#issuecomment-765520322
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pinbox Usually you can do `nix log /nix/store/dabjnd0hc56zc8aas8305bcsq7zl50m9-homeassistant-2021.1.3.drv` to get the full log after having a failed build. And nix-collect-garbage to remove a succeeding build.
