From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command_not_found_handle needs to be rewritten for flakes
Date: Sun, 22 May 2022 11:18:36 +0000
Message-ID: <171054.c1133873526@nixpkgs.nixlore.dev>
In-Reply-To: <171054@nixpkgs.nixlore.dev>
References: <171054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171054#issuecomment-1133873526
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as a alternative [nix-index](https://github.com/bennofs/nix-index) with a [prebuilt index](https://github.com/Mic92/nix-index-database) can be used

If I am not mistaken, that is not very flake compatible because the prebuilt index is only available from the releases of the git repo. Flakes only track branches, not releases. So one would have to pin the prebuilt index and bump it manually?
