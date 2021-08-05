From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 21.05: buildPythonApplication import conflict when two applications are built using different interpreter versions and same named dependencies
Date: Thu, 05 Aug 2021 12:40:06 +0000
Message-ID: <132761.c893426002@nixpkgs.nixlore.dev>
In-Reply-To: <132761@nixpkgs.nixlore.dev>
References: <132761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132761#issuecomment-893426002
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the derivation where you use these two *applications* as `buildInputs` and which you `nix-shell` on, you can unset `PYTHONPATH` in e.g. the `preBuild`.
