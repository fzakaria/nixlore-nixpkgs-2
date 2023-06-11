From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix gi-graphene
Date: Sun, 11 Jun 2023 13:52:58 +0000
Message-ID: <237195.c1586175201@nixpkgs.nixlore.dev>
In-Reply-To: <237195@nixpkgs.nixlore.dev>
References: <237195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237195#issuecomment-1586175201
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there, thx for the PR.

1.  The addBuildDepend fix looks permanent and therefor belongs into configuration-nix.nix
2. Don’t use unmarkBroken in nixpkgs. Instead remove the program from the `broken.yaml` file and run `maintainers/scripts/haskell/regenerate-haskell-packages --fast`.
3. Please fix the commit msg to conform with `CONTRIBUTING.md`
