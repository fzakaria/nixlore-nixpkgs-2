From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/os-release: generate from attrset
Date: Tue, 08 Mar 2022 12:52:47 +0000
Message-ID: <162168.c1061745745@nixpkgs.nixlore.dev>
In-Reply-To: <162168@nixpkgs.nixlore.dev>
References: <162168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162168#issuecomment-1061745745
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


You could also use:

environment.etc."NIXOS".text = "";
