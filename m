From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ostree errors: TLS support is not available
Date: Fri, 16 Apr 2021 20:23:59 +0000
Message-ID: <119634.c821540759@nixpkgs.nixlore.dev>
In-Reply-To: <119634@nixpkgs.nixlore.dev>
References: <119634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119634#issuecomment-821540759
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I set
`GIO_MODULE_DIR = "${glib-networking}/lib/gio/modules/";`
in the derivation, as i've seen suggsted, I get "Failed to load TLS database: Failed to load system trust store: Error while reading file." instead
