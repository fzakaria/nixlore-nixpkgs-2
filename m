From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allowing NixOS VM's to be run on macOS
Date: Wed, 08 Jun 2022 17:13:49 +0000
Message-ID: <108984.c1150181889@nixpkgs.nixlore.dev>
In-Reply-To: <108984@nixpkgs.nixlore.dev>
References: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1150181889
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once this shakes out for an actual remote builder, it does seem like -- if it's possible -- being able to create an auto-generated little QEMU VM that can be sshed into as a local-ish remote builder might be an important additional step. My little hand-rolled QEMU NixOS VM involved a fair bit of guess-and-checking BIOS settings in `configuration.nix` to be compatible with QEMU and partitioning just so, but it works okay. Is there a fundamental reason that the builders themselves can't be virtual machines running locally?
