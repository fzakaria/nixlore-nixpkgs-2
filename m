From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimpPlugins: replace references to registry.gimp.org
Date: Tue, 10 Nov 2020 21:55:36 +0000
Message-ID: <103348.c724990512@nixpkgs.nixlore.dev>
In-Reply-To: <103348@nixpkgs.nixlore.dev>
References: <103348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103348#issuecomment-724990512
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A gimpPlugins --option substituters ''` should work. You might want to comment out things like gmic and `buildInputs` temporarily, to avoid downloading stuff like qt.
