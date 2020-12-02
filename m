From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marker: init at 2020.04.04
Date: Wed, 02 Dec 2020 22:32:48 +0000
Message-ID: <100653.c737536099@nixpkgs.nixlore.dev>
In-Reply-To: <100653@nixpkgs.nixlore.dev>
References: <100653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100653#issuecomment-737536099
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trepetti, this didn't work for me:
```console
$ nix-channel --add https://nixos.org/channels/nixpkgs-unstable unstable
$ nix-env -iA unstable.marker

error: attribute 'unstable' in selection path 'unstable.marker' not found
```
