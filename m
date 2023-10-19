From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn3: Add support for systemd-resolved
Date: Thu, 19 Oct 2023 04:56:06 +0000
Message-ID: <242371.c1769939847@nixpkgs.nixlore.dev>
In-Reply-To: <242371@nixpkgs.nixlore.dev>
References: <242371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242371#issuecomment-1769939847
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> kind of a one-shot service

I did this in my PR(#227687), where I also just create a symlink in package to /var. This fixes cli commands perfectly. But that doesn't matter anymore, all I wanted was to fix openvpn on my system with resolved
