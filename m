From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: build on darwin
Date: Sun, 27 Dec 2020 15:22:36 +0000
Message-ID: <97101.c751479980@nixpkgs.nixlore.dev>
In-Reply-To: <97101@nixpkgs.nixlore.dev>
References: <97101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97101#issuecomment-751479980
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I'm stuck, because I cannot even start to build `wxmac` locally. `nixpkgs-review rev HEAD -p wxmac` fails:

```log
  checking whether we are cross compiling... configure: error: in `/private/var/folders/8v/x5w4x7t942b6czr737rd1x0m0000gn/T/nix-build-wxmac-3.0.5.1.drv-0/source':
  configure: error: cannot run C compiled programs.
  If you meant to cross compile, use `--host'.
```

@SuperSandro2000 How did you get this to work in the first place?
