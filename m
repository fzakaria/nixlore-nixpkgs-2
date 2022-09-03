From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd-nspawn: NixOS conf only allows to map a single port
Date: Sat, 03 Sep 2022 23:41:02 +0000
Message-ID: <189506.c1236214031@nixpkgs.nixlore.dev>
In-Reply-To: <189506@nixpkgs.nixlore.dev>
References: <189506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189506#issuecomment-1236214031
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes setting the option to a list is supported by all `*Config` options as far as I'm aware, and results in multiple directives of the same name to be generated. Perhaps this should be better documented but I'm not sure where it should be better documented. And seeing as the solution exists, I think this issue can be closed.
