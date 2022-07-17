From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stb: add pkgconfig file
Date: Sun, 17 Jul 2022 04:13:49 +0000
Message-ID: <173412.c1186393476@nixpkgs.nixlore.dev>
In-Reply-To: <173412@nixpkgs.nixlore.dev>
References: <173412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173412#issuecomment-1186393476
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I create the file externally in a library I maintain:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/glm/glm.pc.in

And then use `substituteAll`:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/glm/default.nix#L61=

IMO looks cleaner this way.
