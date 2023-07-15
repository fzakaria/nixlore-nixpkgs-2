From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: support adding additional compatibility packages
Date: Sat, 15 Jul 2023 10:22:18 +0000
Message-ID: <189398.c1636729710@nixpkgs.nixlore.dev>
In-Reply-To: <189398@nixpkgs.nixlore.dev>
References: <189398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189398#issuecomment-1636729710
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are basically some Json files with some required fields. Proton-ge does ship some (as comparison).
One file does define which compat is provided (eG windows to Linux) the display name and the other file, where the binary is located and such.
I found this as spec https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/393bb134fc01f96d68925d6bfe300d58b97744ac/docs/steam-compat-tool-interface.md
