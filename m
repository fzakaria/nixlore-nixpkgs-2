From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-device: add keyutils to extraDependencies
Date: Thu, 06 Jan 2022 14:34:39 +0000
Message-ID: <153724.c1006638424@nixpkgs.nixlore.dev>
In-Reply-To: <153724@nixpkgs.nixlore.dev>
References: <153724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153724#issuecomment-1006638424
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This didn't fix the test for me (commit 62b132f3).  Well, let's trigger ofborg anyway:
@ofborg test installer.simple
