From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Typora package (link) broken.
Date: Fri, 05 Jun 2020 21:55:38 +0000
Message-ID: <89482.c639844325@nixpkgs.nixlore.dev>
In-Reply-To: <89482@nixpkgs.nixlore.dev>
References: <89482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89482#issuecomment-639844325
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jensbin I tried updating to 0.9.89 with sha256 `0gk8j13z1ymad34zzcy4vqwyjgd5khgyw5xjj9rbzm5v537kqmx6` but the .deb has setuid for the chrome sandbox and with `unpackPhase = "dpkg-deb --fsys-tarfile $src | tar xf -";` it builds, but crashes at startup.
