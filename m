From: "JJJHolscher" <JJJHolscher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: Video DownloadHelper Companion App (vdhcoapp)
Date: Wed, 09 Oct 2024 12:10:06 +0000
Message-ID: <112046.c2402144070@nixpkgs.nixlore.dev>
In-Reply-To: <112046@nixpkgs.nixlore.dev>
References: <112046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112046#issuecomment-2402144070
X-GitHub-Login: JJJHolscher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your work.
I noticed I had to do a `vdhcoapp install` after a `nixos-rebuild switch` in order for the extension to detect the package.
It seems there might be [a way](https://github.com/NixOS/nixpkgs/pull/300051#issuecomment-2060047867) to have this be done automatically, but I did not understand it.

 The `firefox.nix` module that I import to my NixOS config looks like this.
```nix
programs.firefox.enable = true;
programs.firefox.policies.ExtensionSettings = { <stuff> };
environment.systemPackages = [ pkgs.vdhcoapp ];
```
Does anyone want to spell out for me what change eliminates the need for the manual `vdhcoapp install`?
I'll add your answer to the [video-downloadhelper github disscussions](https://github.com/aclap-dev/video-downloadhelper/discussions) so others can more easily find it.
