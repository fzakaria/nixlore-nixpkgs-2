From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation: implement kubevirt config
Date: Tue, 21 Dec 2021 07:11:20 +0000
Message-ID: <151482.c998528286@nixpkgs.nixlore.dev>
In-Reply-To: <151482@nixpkgs.nixlore.dev>
References: <151482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151482#issuecomment-998528286
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

why don't you merge the 2 files into one in `modules/virtualisiation/kubevirt.nix` ? the nixos-generators PR can then just import that module and would be more minimal
