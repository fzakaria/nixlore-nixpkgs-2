From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/openvpn: add network namespace support
Date: Thu, 16 Sep 2021 17:51:20 +0000
Message-ID: <109643.c921108638@nixpkgs.nixlore.dev>
In-Reply-To: <109643@nixpkgs.nixlore.dev>
References: <109643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109643#issuecomment-921108638
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [X] Alias `services.openvpn.server.${server}.{up,down}` to `services.openvpn.server.${server}.settings.{up,down}` using `mkAliasDefinitions`.
- [X] Add `services.openvpn.server.${server}.enable` option, `true` by default, to disable a server without commenting it out.
