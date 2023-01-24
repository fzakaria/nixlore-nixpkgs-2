From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compdb: init at 0.2.0
Date: Tue, 24 Jan 2023 07:53:21 +0000
Message-ID: <210570.c1401510957@nixpkgs.nixlore.dev>
In-Reply-To: <210570@nixpkgs.nixlore.dev>
References: <210570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210570#issuecomment-1401510957
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also there's one more question to ask: it this a python application (only interested in the executable, not importing it as a python package) or not. For python applications, we use the `buildPythonApplication` function, while for python packages (useful for importing), we keep them in `pkgs/top-level/python-packages.nix`, so that they are built for all python versions rather than for only the default version.
