From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk: input methods stop working for gtk apps after version 3.24.32 under wayland (sway)
Date: Wed, 11 May 2022 16:00:33 +0000
Message-ID: <172406.c1123964826@nixpkgs.nixlore.dev>
In-Reply-To: <172406@nixpkgs.nixlore.dev>
References: <172406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172406#issuecomment-1123964826
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we still want to have the file cleared everywhere other than in GTK, which the setup hook does. So we just need to add the code you mention in the opening post to `postInstall` of `gtk3`.
