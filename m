From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cloud-init: fix hostname and resolvconf configuration
Date: Wed, 19 Oct 2022 10:35:35 +0000
Message-ID: <193715.c1283790709@nixpkgs.nixlore.dev>
In-Reply-To: <193715@nixpkgs.nixlore.dev>
References: <193715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193715#issuecomment-1283790709
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/195505 marked the test as broken. This PR should also prevent cases where a failing test runs till the test times out.
