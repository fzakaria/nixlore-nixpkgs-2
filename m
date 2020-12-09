From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: microcodeIntel update makes ASUS UX305CA unbootable
Date: Wed, 09 Dec 2020 14:37:38 +0000
Message-ID: <105172.c741813060@nixpkgs.nixlore.dev>
In-Reply-To: <105172@nixpkgs.nixlore.dev>
References: <105172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105172#issuecomment-741813060
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And for others, that come across this issue, here is an overlay that downgrades the derivation:

https://github.com/NeQuissimus/DevSetup/blob/8803c4443ea0ff76b333f76796cbc60c4bc1b708/ux305c.nix#L37-L39
https://github.com/NeQuissimus/DevSetup/blob/8803c4443ea0ff76b333f76796cbc60c4bc1b708/ux305c-overlay.nix
