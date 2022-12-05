From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Mon, 05 Dec 2022 20:55:22 +0000
Message-ID: <193216.rc1040085985@nixpkgs.nixlore.dev>
In-Reply-To: <193216.r1205258323@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.r1205258323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r1040085985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/nimbus/beacon-node.xml b/nixos/modules/services/blockchain/nimbus/beacon-node.xml
> @@ -0,0 +1,61 @@
> +<chapter xmlns="http://docbook.org/ns/docbook"

New documentation should no longer be in docbook which we are slowly removing but in markdown and for now needs a translation to docbook.
