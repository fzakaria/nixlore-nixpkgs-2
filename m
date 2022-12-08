From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgbrd-grabber: fix build
Date: Thu, 08 Dec 2022 14:52:47 +0000
Message-ID: <204863.c1342854297@nixpkgs.nixlore.dev>
In-Reply-To: <204863@nixpkgs.nixlore.dev>
References: <204863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204863#issuecomment-1342854297
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should set
```nix
preBuild = ''
  export HOME=$TMPDIR
'';
```
to fix the darwin builds
