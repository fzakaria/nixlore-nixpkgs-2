From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: init
Date: Sun, 15 Jan 2023 18:52:24 +0000
Message-ID: <210790.c1383224113@nixpkgs.nixlore.dev>
In-Reply-To: <210790@nixpkgs.nixlore.dev>
References: <210790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210790#issuecomment-1383224113
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This actually does not work as the gitea service is currently written since the `gitea` binary name is hardcoded in even when the packages are switched out. Forgejo uses a `forgejo` binary.
