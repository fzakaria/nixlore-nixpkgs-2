From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: fails to find libGLESv2.so.2, which causes gpu acceleration to be disabled
Date: Mon, 24 Jul 2023 20:13:09 +0000
Message-ID: <243372.c1648540101@nixpkgs.nixlore.dev>
In-Reply-To: <243372@nixpkgs.nixlore.dev>
References: <243372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243372#issuecomment-1648540101
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't get it to work with vscode sadly.

`vscode = super.vscode.overrideAttrs (super: {
	libPath = lib.makeLibraryPath [pkgs.libglvnd];
});`
