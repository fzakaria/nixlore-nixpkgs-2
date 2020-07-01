From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: init at 3.36.4
Date: Wed, 01 Jul 2020 16:05:44 +0000
Message-ID: <91504.c652508752@nixpkgs.nixlore.dev>
In-Reply-To: <91504@nixpkgs.nixlore.dev>
References: <91504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91504#issuecomment-652508752
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue is that evolution only looks for plug-ins in its directory tree, so we need to create `evolution-with-plugins` expression as described in https://github.com/NixOS/nixpkgs/issues/12847#issuecomment-354350825 or https://discourse.nixos.org/t/writing-derivation-for-a-plugin-to-evolution-data-server/2719
