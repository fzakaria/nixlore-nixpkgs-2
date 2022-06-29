From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iptables: 1.8.7 -> 1.8.8
Date: Wed, 29 Jun 2022 13:39:34 +0000
Message-ID: <173114.c1169994245@nixpkgs.nixlore.dev>
In-Reply-To: <173114@nixpkgs.nixlore.dev>
References: <173114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173114#issuecomment-1169994245
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the iptables build on Musl.  Fix is #179570.
