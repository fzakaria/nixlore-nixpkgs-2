From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: make sure all the device nodes are created in stage1
Date: Sun, 03 Jul 2022 04:14:01 +0000
Message-ID: <179693.c1173008159@nixpkgs.nixlore.dev>
In-Reply-To: <179693@nixpkgs.nixlore.dev>
References: <179693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179693#issuecomment-1173008159
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 with https://github.com/NixOS/nixpkgs/issues/80038 in mind, this looks like we can drop the patch in the systemd derivation alltogether, and only override it via the module system in the non-initrd case?
