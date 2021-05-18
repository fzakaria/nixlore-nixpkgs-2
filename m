From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Tue, 18 May 2021 13:07:20 +0000
Message-ID: <118232.r662020805@nixpkgs.nixlore.dev>
In-Reply-To: <118232@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#pullrequestreview-662020805
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a partial review of the update script. It is quite cleanly written and documented. I had some trouble following the logic in `generate_extension_versions` but starting from the entrypoint at the bottom would probably make it clearer. Will try it when I get some more time.

I am a bit worried about the running time. How long does it usually take to finish? For example, running `maintainers/scripts/update.py` on gnome package set serially was unbearable and that is only about two hundred packages. Do you think this would be parallelizable (e.g. using asyncio like the update.nix)?
