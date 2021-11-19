From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc: 1.41.0 -> 1.42.0
Date: Fri, 19 Nov 2021 17:54:49 +0000
Message-ID: <146580.c974284324@nixpkgs.nixlore.dev>
In-Reply-To: <146580@nixpkgs.nixlore.dev>
References: <146580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146580#issuecomment-974284324
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, this apparently broke build on aarch64-linux: https://hydra.nixos.org/log/1wk57s15jqb7grx237lk3v56qmninxcp-grpc-1.42.0.drv

EDIT: I see the OfBorg CI also found the same error.
