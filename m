From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: unbreak
Date: Wed, 27 Apr 2022 13:35:52 +0000
Message-ID: <166907.c1111012379@nixpkgs.nixlore.dev>
In-Reply-To: <166907@nixpkgs.nixlore.dev>
References: <166907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166907#issuecomment-1111012379
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



```
error: Function called without required argument "python" at /home/artturin/.cache/nixpkgs-review/pr-170433/nixpkgs/pkgs/applications/video/davinci-resolve/default.nix:19, did you mean "jython", "python2" or "python3"?
```

python is an alias to python2 so it can't be used in nixpkgs
https://github.com/NixOS/nixpkgs/pull/170622
