From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Screenshot Tool doesn't work without `gjs` installed
Date: Mon, 30 Aug 2021 11:49:23 +0000
Message-ID: <136112.c908275703@nixpkgs.nixlore.dev>
In-Reply-To: <136112@nixpkgs.nixlore.dev>
References: <136112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136112#issuecomment-908275703
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is either a shebang thing or an explicit `exec` call. The former should be trivial to resolve with `chmod +x`, `gjs` in `buildInputs` and `patchShebangs`; the latter would require a patch.
