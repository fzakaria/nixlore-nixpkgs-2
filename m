From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gjs: 1.64.2 -> 1.64.3
Date: Wed, 10 Jun 2020 18:00:02 +0000
Message-ID: <89955.c642169162@nixpkgs.nixlore.dev>
In-Reply-To: <89955@nixpkgs.nixlore.dev>
References: <89955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89955#issuecomment-642169162
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, unfortunately the installedTests have been broken for a while: https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.installed-tests.gjs.x86_64-linux 

IIRC the environment require something extra for the Gio override test. Think we looked at it when doing 3.36 without finding a solution?
