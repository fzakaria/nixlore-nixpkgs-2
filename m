From: "m4dc4p" <m4dc4p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to update modified time on files in docker image
Date: Wed, 19 Oct 2022 20:28:40 +0000
Message-ID: <196804.c1284536129@nixpkgs.nixlore.dev>
In-Reply-To: <196804@nixpkgs.nixlore.dev>
References: <196804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196804#issuecomment-1284536129
X-GitHub-Login: m4dc4p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nix hardcodes a specific time to files in the nix store to be reproducible. That cannot be turned off.

Understood. Is there any way to modify the files after they are put in the layer? It seemed like `runAsRoot` would do it, but that requires `kvm` & Linux ... hard for me to come by (don't ask).

Thanks for looking!
