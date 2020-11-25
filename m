From: "EuAndreh" <EuAndreh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add md4c, pymd4c and mdpo packages
Date: Wed, 25 Nov 2020 01:09:37 +0000
Message-ID: <102668.c733398666@nixpkgs.nixlore.dev>
In-Reply-To: <102668@nixpkgs.nixlore.dev>
References: <102668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102668#issuecomment-733398666
X-GitHub-Login: EuAndreh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sandro <notifications@github.com> writes:

> At least ``pymd4c`` is python3.6 plus and fails to build on python27.
> Can you change that and check the other packages for similar version
> restrictions?

The change is just to use `python3Packages.buildPythonPackage` instead?
