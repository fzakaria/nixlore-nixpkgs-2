From: "benpye" <benpye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Fri, 04 Feb 2022 07:21:21 +0000
Message-ID: <97372.c1029719498@nixpkgs.nixlore.dev>
In-Reply-To: <97372@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#issuecomment-1029719498
X-GitHub-Login: benpye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks possible now, as of 2.5.0 timescaledb supports PostgreSQL 14 and promscale 0.7.0 adds support. I've gotten this working in my flake - https://github.com/benpye/nix-config/blob/main/modules/services/promscale.nix . Do you want to try and update this PR or are you happy if I try and submit my version?

Next on my list is to try and get the promscale extension building too.
