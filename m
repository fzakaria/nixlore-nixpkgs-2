From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (nixos/system/boot): make stage-2 respect `boot.initrd.verbose` flag
Date: Wed, 19 Jan 2022 19:48:27 +0000
Message-ID: <155622.c1016811925@nixpkgs.nixlore.dev>
In-Reply-To: <155622@nixpkgs.nixlore.dev>
References: <155622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155622#issuecomment-1016811925
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be nice if this had a NixOS test

I’ve taken a look at the boot tests but none of them seems to somehow check for the output of the script? They all seem to spin up some machine and check if it booted correctly. Is there documentation for the test framework? 

Maybe someone more experienced can chime in and write a test instead of me having to tinker around for two hours to make it work :)
