From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openconnect: Add NixOS module for declarative OpenConnect VPNs
Date: Sat, 09 Apr 2022 01:47:28 +0000
Message-ID: <165883.r937063008@nixpkgs.nixlore.dev>
In-Reply-To: <165883@nixpkgs.nixlore.dev>
References: <165883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165883#pullrequestreview-937063008
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

would say this looks reasonable. some hardening would be nice to have (like ProtectHome and friends, or dropping capabilities the vpn won't need), but not sure how feasible that is here.
