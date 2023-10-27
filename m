From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: stop wrapping ping with cap_net_raw
Date: Fri, 27 Oct 2023 08:04:45 +0000
Message-ID: <253764.c1782479642@nixpkgs.nixlore.dev>
In-Reply-To: <253764@nixpkgs.nixlore.dev>
References: <253764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253764#issuecomment-1782479642
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note, that the assumption, that the default settings of systemd get applied is not true in the current nixpkgs. Because the sysctl.d lookup won't find the defaults without enabled sysconfdir.
