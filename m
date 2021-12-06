From: "tommy4st" <tommy4st@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome files "trash:///" Operation not supported
Date: Mon, 06 Dec 2021 13:27:04 +0000
Message-ID: <140860.c986775276@nixpkgs.nixlore.dev>
In-Reply-To: <140860@nixpkgs.nixlore.dev>
References: <140860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140860#issuecomment-986775276
X-GitHub-Login: tommy4st
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And here is my env

$ env | grep GIO_EXTRA_MODULES
GIO_EXTRA_MODULES=/nix/store/68c58b09wb0rg6zqj79apcanfgcamvh3-glib-networking-2.70.0/lib/gio/modules:/nix/store/p9dh7v3d05kz4id8k0q8a67npvd7nnm8-gvfs-1.48.1/lib/gio/modules:/nix/store/myyrjzc3fna3jqv0pgqygcw88ylppc9r-dconf-0.40.0-lib/lib/gio/modules

Funny thing, while I gathered this info: I ran `nautilus` right in this shell and ... everything worked! After I closed this nautilus instance and opened it using the overview, it didn't work anymore. Does this help in any way?
