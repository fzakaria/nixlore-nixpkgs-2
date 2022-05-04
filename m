From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.nbclient` does not work: `import nbclient` fails
Date: Wed, 04 May 2022 06:08:26 +0000
Message-ID: <171493.c1116959285@nixpkgs.nixlore.dev>
In-Reply-To: <171493@nixpkgs.nixlore.dev>
References: <171493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171493#issuecomment-1116959285
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following directory structure in the build output:
```
❯ tree /nix/store/j5789sc21lcnawwpm91ba2lxbpcwip1m-python3.9-nbclient-0.6.2
/nix/store/j5789sc21lcnawwpm91ba2lxbpcwip1m-python3.9-nbclient-0.6.2
├── lib
│   └── python3.9
│       └── site-packages
└── nix-support
    └── propagated-build-inputs

4 directories, 1 file
```
