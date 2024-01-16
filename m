From: "avinashkanaujiya" <avinashkanaujiya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.flask-security-too: fix build failure
Date: Tue, 16 Jan 2024 15:12:54 +0000
Message-ID: <192456.c1893946590@nixpkgs.nixlore.dev>
In-Reply-To: <192456@nixpkgs.nixlore.dev>
References: <192456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192456#issuecomment-1893946590
X-GitHub-Login: avinashkanaujiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my nix-build started failing, with flask security too pkg, can anyone help me with it.  

```
Package ‘python3.11-flask-security-too-5.3.3’ in /nix/store/8sk1p3f5q05wxi8n1g2c7jdiw48x83r3-nixos/nixos/pkgs/development/python-modules/flask-security-too/default.nix:128 is marked as broken, refusing to evaluate.
```

Tried to allowBroken pkg, but test cases failed for it

Anyway to know, which pkg needs it, so that I can remove it.
