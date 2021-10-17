From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vopono: init at 0.8.6
Date: Sun, 17 Oct 2021 22:15:03 +0000
Message-ID: <141989.c945203996@nixpkgs.nixlore.dev>
In-Reply-To: <141989@nixpkgs.nixlore.dev>
References: <141989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141989#issuecomment-945203996
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It may be still missing runtime dependencies.

The runtime dependencies depend on the desired type of VPN connection:
- openfortivpn – for FortiClient VPN connections
- openvpn  – for OpenVPN connections
- shadowsocks-libev – for Shadowsocks support (Mullvad)
- wireguard-tools – for Wireguard connections

The needed tools are expected to be found in the PATH, and should be installed separately.
