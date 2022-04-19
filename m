From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Tue, 19 Apr 2022 06:27:42 +0000
Message-ID: <161788.c1102142961@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1102142961
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There should be a new step to optionally allow unfree software. It needs a text that explains what that means "NixOS is fully open source, but it also provides software packages with unfree licenses. by default unfree packages are not allowed, but you can enable it here" ...

I'll look into adding that as an option, but for now everything (hopefully) works as intended. From the testing I've done, installations finish without errors. @davidak can you test the installation on your laptop again? I don't have hardware on me to test the unfree module detection, but it worked for me if I manually changed `hardware-configuration.nix`.
 Also new ISOs are uploaded
