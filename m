From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_flatpak:_1.10.2_=E2=86=92_1.12.2?=
Date: Sat, 16 Oct 2021 21:29:09 +0000
Message-ID: <141913.c945010044@nixpkgs.nixlore.dev>
In-Reply-To: <141913@nixpkgs.nixlore.dev>
References: <141913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141913#issuecomment-945010044
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the changes, it is possible to delete `use-flatpak-from-path.patch` and drop `fetchpatch` from arguments.

We should also check that https://github.com/flatpak/flatpak/commit/a99b748931e6444dadb0d0c8c1565da23f755800 which introduced the `FLATPAK_BINARY` does not conflict with our upstreamed patch https://github.com/flatpak/flatpak/commit/495449daf6d3c072519a36c9e4bc6cc1da4d31db (does not seem to based on the code changes) and that the environment variable applies everywhere it did in `use-flatpak-from-path.patch`.
