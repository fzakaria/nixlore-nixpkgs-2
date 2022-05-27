From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] prometheus-dmarc-exporter: don't use poetry2nix
Date: Fri, 27 May 2022 02:39:06 +0000
Message-ID: <174804.c1139225387@nixpkgs.nixlore.dev>
In-Reply-To: <174804@nixpkgs.nixlore.dev>
References: <174804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174804#issuecomment-1139225387
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The evaluation error in https://github.com/NixOS/nixpkgs/pull/174629#issuecomment-1138426280 was caused by a legitimate incompatibility where upstream had marked the package as incompatible with 3.10+.

Additionally there are no wheels downloaded from PyPi for this package.
