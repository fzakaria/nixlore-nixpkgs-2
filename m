From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libnatpmp.so.1 not executable
Date: Thu, 23 Sep 2021 17:22:56 +0000
Message-ID: <139197.c926009692@nixpkgs.nixlore.dev>
In-Reply-To: <139197@nixpkgs.nixlore.dev>
References: <139197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139197#issuecomment-926009692
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fedora does this https://src.fedoraproject.org/rpms/libnatpmp/blob/f34/f/libnatpmp.spec#_38

either chmod or patch the install command in Makefile
