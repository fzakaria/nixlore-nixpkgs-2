From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Markdown to Docbook pandoc conversion loses information about language in fenced code block
Date: Fri, 04 Jun 2021 07:25:44 +0000
Message-ID: <125511.c854436749@nixpkgs.nixlore.dev>
In-Reply-To: <125511@nixpkgs.nixlore.dev>
References: <125511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125511#issuecomment-854436749
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another method would be sending https://gitlab.com/rycee/presentations/-/raw/da77a89576fe8eed2a8b4f73e29b31895d45c98f/2019-12-cph-nur/nix-syntax.xml upstream to KDE. And maybe removing nix from the list of file extensions for bash:

https://github.com/KDE/syntax-highlighting/blob/09d72d8a90824739062a43fdd61a1763a86f8f35/data/syntax/bash.xml#L42
