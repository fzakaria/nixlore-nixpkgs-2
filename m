From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hub: switch to go 1.17
Date: Mon, 18 Jul 2022 14:02:34 +0000
Message-ID: <181942.c1187513824@nixpkgs.nixlore.dev>
In-Reply-To: <181942@nixpkgs.nixlore.dev>
References: <181942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181942#issuecomment-1187513824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is only on darwin https://hydra.nixos.org/build/183979425/nixlog/1 and related to them pinning a to old ``golang.org/x/sys`` package. The right fix here is to update it. I'll check upstream if we have a patch there already and otherwise create one.
