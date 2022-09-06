From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.imap-backup: init at 4.1.2
Date: Tue, 06 Sep 2022 12:27:02 +0000
Message-ID: <154034.c1238081685@nixpkgs.nixlore.dev>
In-Reply-To: <154034@nixpkgs.nixlore.dev>
References: <154034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154034#issuecomment-1238081685
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed to build for me :(
```
error: attribute 'mail' missing

       at /home/onny/.cache/nixpkgs-review/pr-154034/nixpkgs/pkgs/development/ruby-modules/bundled-common/functions.nix:91:29:

           90|     gemName = name;
           91|     gemPath = map (gemName: gems.${gemName}) (attrs.dependencies or []);
             |                             ^
           92|   });
       Did you mean one of haml, mab or magic?
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --expr (import /nix/store/migyqw96w36hb22cyh5sjv07l6khnd4f-nixpkgs-review-2.7.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /tmp/tmp_jcs8gyl; }) failed to run, /tmp/tmp_jcs8gyl was stored inspection
https://github.com/NixOS/nixpkgs/pull/154034 failed to build
```
