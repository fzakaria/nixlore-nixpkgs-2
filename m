From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python library 'shellingham' fails to build
Date: Thu, 04 Jun 2020 08:28:45 +0000
Message-ID: <89448.c638695810@nixpkgs.nixlore.dev>
In-Reply-To: <89448@nixpkgs.nixlore.dev>
References: <89448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89448#issuecomment-638695810
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tar-ball for version 1.3.2
(https://pypi.org/project/shellingham/#files)

indeed lacks the setup.py file, while 1.3.1 still has it.

Consequently, reverting the "shellingham 1.3.1 -> 1.3.2 commit" (e36caa13c6fb461ef2b6ba28942f2f45d8f91fcc), fixes the issue and shellingham builds fine again.

@FRidh (upgroad commiter), did you test the update of this package and did it work for you?
