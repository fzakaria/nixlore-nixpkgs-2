From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.unittestCheckHook: init
Date: Fri, 19 Aug 2022 19:01:53 +0000
Message-ID: <185430.c1221008812@nixpkgs.nixlore.dev>
In-Reply-To: <185430@nixpkgs.nixlore.dev>
References: <185430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185430#issuecomment-1221008812
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke tests in `.bitstring`: https://hydra.nixos.org/build/187598212
(the "treewide" commit, according to my bisect)
