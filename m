From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: systemd unit hardening of exporters
Date: Sat, 14 Aug 2021 16:08:38 +0000
Message-ID: <133189.c898912984@nixpkgs.nixlore.dev>
In-Reply-To: <133189@nixpkgs.nixlore.dev>
References: <133189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133189#issuecomment-898912984
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The OpenVPN exporter has been broken with OpenVPN 2.5.0 (31cf796be6026d5abe83d2431483fa553715986a). I submitted an issue upstream: https://github.com/kumina/openvpn_exporter/issues/48

Maybe we could:
option 1) mark the OpenVPN exporter broken for now and stop testing it,
option 2) patch the OpenVPN exporter.

What is your opinion?
