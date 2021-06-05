From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: add `interfaceName` option
Date: Sat, 05 Jun 2021 00:07:34 +0000
Message-ID: <125731.c855148428@nixpkgs.nixlore.dev>
In-Reply-To: <125731@nixpkgs.nixlore.dev>
References: <125731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125731#issuecomment-855148428
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can I ask why you want this? That functionality is mostly there to support OSes that forbid arbitrary names for tuntap interfaces (iirc openbsd only lets you call them tunX). I'm curious what the motivation is to rename it.

(I ask because if it makes sense beyond NixOS, I can adjust the upstream file to make it easier)
