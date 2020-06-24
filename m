From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: crashes when trying to open a file selection dialog
Date: Wed, 24 Jun 2020 23:46:18 +0000
Message-ID: <90645.c649131717@nixpkgs.nixlore.dev>
In-Reply-To: <90645@nixpkgs.nixlore.dev>
References: <90645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90645#issuecomment-649131717
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For file dialog you will need `gtk3` package, looks like it is missing in the `buildInputs`.

The `strictDeps` warning might also be relevant as lutris is python app https://nixos.org/nixpkgs/manual/#ssec-gnome-hooks-gobject-introspection.
