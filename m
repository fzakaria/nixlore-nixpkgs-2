From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nix.sshServe: add write option
Date: Mon, 06 Sep 2021 16:32:00 +0000
Message-ID: <136703.c913761749@nixpkgs.nixlore.dev>
In-Reply-To: <136703@nixpkgs.nixlore.dev>
References: <136703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136703#issuecomment-913761749
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is cleaner IMO.

Matthew's thoughts: I was always wondering whether there was a better way to do this, this makes more sense. This way, there is no procedural if statement in what is supposed to be a functional language, instead the string --write either exists or does not depending on the cfg option.
