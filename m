From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: fix load-path and native-comp-eln-load-path
Date: Wed, 14 Feb 2024 21:03:29 +0000
Message-ID: <251529.c1944586226@nixpkgs.nixlore.dev>
In-Reply-To: <251529@nixpkgs.nixlore.dev>
References: <251529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251529#issuecomment-1944586226
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason this broke my doom-emacs:
```
Unexpected error in Doom’s core: "/home/greg/.config/emacs/lisp/doom-cli.el", (file-missing "Cannot open load file" "No such file or directory" "/nix/store/6kfv9f52nnhvx436r4icmr0nd386sk50-emacs-unstable-with-packages-29.2/share/emacs/site-lisp/site-start")
```
