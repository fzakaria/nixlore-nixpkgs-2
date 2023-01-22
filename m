From: "mskf1383" <mskf1383@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: refactor
Date: Sun, 22 Jan 2023 16:12:50 +0000
Message-ID: <211867.c1399532941@nixpkgs.nixlore.dev>
In-Reply-To: <211867@nixpkgs.nixlore.dev>
References: <211867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211867#issuecomment-1399532941
X-GitHub-Login: mskf1383
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you test nix build "github:NixOS/nixpkgs?ref=pull/211867/head#scilab-bin", and then check which binaries under result/bin run?

Main file is `scilab`.

These files has shortcut in graphical environment programs menu:
`scilab`, `scinotes`, `xcos`, `scilab-cli` and `scilab-adv-cli`

these are only available from command line:
`modelicac`, `modelicat` and `XML2Modelica`
