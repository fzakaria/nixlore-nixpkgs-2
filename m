From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qemu-vm.nix` does not escape disk image path
Date: Thu, 04 May 2023 08:33:15 +0000
Message-ID: <229729.c1534300843@nixpkgs.nixlore.dev>
In-Reply-To: <229729@nixpkgs.nixlore.dev>
References: <229729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229729#issuecomment-1534300843
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, here it is. As far as I could see this seems the online place in the script where the variable was not properly escaped. A quick test via `nix run <nixpkgs-fork>#darwin.builder` from a folder containing spaces worked as expected.
