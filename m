From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocamlPackages, coq: remove liblgtk
Date: Sun, 16 Jan 2022 23:45:00 +0000
Message-ID: <155155.c1013980315@nixpkgs.nixlore.dev>
In-Reply-To: <155155@nixpkgs.nixlore.dev>
References: <155155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155155#issuecomment-1013980315
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just discovered #155204 which removes the `libglade` dependency for `lablgtk`. With that, I could probably leave the packages in for now. However, since they also depend on Gtk2 which is EOL as well, it would be equally fine to just remove them (or some of them). What do you think?
