From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firewall: handle conntrack helper autodetection being removed in 6.0
Date: Tue, 23 May 2023 12:17:09 +0000
Message-ID: <219455.c1559177681@nixpkgs.nixlore.dev>
In-Reply-To: <219455@nixpkgs.nixlore.dev>
References: <219455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219455#issuecomment-1559177681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do I migrate away from this setting? Need to have access to the sysctl setting ``net.netfilter.nf_conntrack_max`` at boot to increase it. When not auto loading the conntrack helpers, the setting does not exist.
