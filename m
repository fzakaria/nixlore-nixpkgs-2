From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/packetbeat: Add basic module for packetbeat
Date: Sat, 08 Aug 2020 19:11:32 +0000
Message-ID: <94862.c670963535@nixpkgs.nixlore.dev>
In-Reply-To: <94862@nixpkgs.nixlore.dev>
References: <94862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94862#issuecomment-670963535
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A bit of a rough sketch but what about something like [this](https://github.com/NixOS/nixpkgs/compare/master...aanderse:packetbeat)?

Well, I've merged your suggestion and fixed it up a bit, however I cannot get it to evaluate. It would seem like there is something wrong with the lib.formats.yaml.generate call, I get the following error message:
`error: value is a function while a set was expected, at /home/lejonet/sources/builddirs/lejonet-nixpkgs/nixos/modules/services/logging/packetbeat.nix:149:20`
Thus I cannot test if it'll work or not, even tho I very much prefer the module to be in this way. Its also a matter of it generating a config file that packetbeat accepts.
