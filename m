From: "JackKelly-Bellroy" <JackKelly-Bellroy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-sam-cli: fix dependency version bounds
Date: Wed, 13 Jan 2021 05:43:25 +0000
Message-ID: <109247.r566907317@nixpkgs.nixlore.dev>
In-Reply-To: <109247@nixpkgs.nixlore.dev>
References: <109247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109247#pullrequestreview-566907317
X-GitHub-Login: JackKelly-Bellroy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passes `nix build '(import (builtins.fetchTarball 'https://github.com/lrworth/nixpkgs/archive/fix-aws-sam-cli.tar.gz') {}).aws-sam-cli'` on NixOS.
