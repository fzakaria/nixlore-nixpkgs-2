From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: init
Date: Mon, 16 Jan 2023 05:13:25 +0000
Message-ID: <210790.c1383503620@nixpkgs.nixlore.dev>
In-Reply-To: <210790@nixpkgs.nixlore.dev>
References: <210790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210790#issuecomment-1383503620
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah using `getExe` would work.
If we want to look to the future, we could have `services.forgejo` serve as an alias to `services.gitea` with the Forgejo package selected, but I don't know if that is a good idea
