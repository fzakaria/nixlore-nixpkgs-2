From: "JasonWoof" <JasonWoof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs say lustrate "won't touch", but it duplicates
Date: Mon, 04 Oct 2021 00:56:14 +0000
Message-ID: <140385.c933065945@nixpkgs.nixlore.dev>
In-Reply-To: <140385@nixpkgs.nixlore.dev>
References: <140385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140385#issuecomment-933065945
X-GitHub-Login: JasonWoof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, I found the source code to the documentation:

https://github.com/NixOS/nixpkgs/blob/48dc5e4ba6f45edbfe7e764468529fd19f1ccfad/nixos/doc/manual/from_md/installation/installing-from-other-distro.section.xml#L269

Oooh, if the script could be changed to match the docs that would be cool :)

I think it'd be cool if it actually didn't touch the files. There's some complexity with parent directories.
