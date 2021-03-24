From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: Fix failing patch when cross compiling to Arm32
Date: Wed, 24 Mar 2021 20:02:44 +0000
Message-ID: <117279.c806150806@nixpkgs.nixlore.dev>
In-Reply-To: <117279@nixpkgs.nixlore.dev>
References: <117279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117279#issuecomment-806150806
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch wasn't failing (I first thought you meant that) but perhaps it isn't needed anymore.  The cross-compilation I tried works both before and after this PR.
> --arg crossSystem '(import ./lib).systems.examples.armv7l-hf-multiplatform'
