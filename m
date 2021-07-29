From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crystal broken on darwin/macOS (not just 0.32.x)
Date: Thu, 29 Jul 2021 21:08:18 +0000
Message-ID: <131268.c889459512@nixpkgs.nixlore.dev>
In-Reply-To: <131268@nixpkgs.nixlore.dev>
References: <131268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131268#issuecomment-889459512
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after running nixpkgs-review send the contents of the files in logs/

you can build only one or more packages by using the -p option like so
```nixpkgs-review pr 131808 -p mint -p oq```

you dont have to run both the gh command and nixpkgs-review just either one
with the gh command you'd just run the normal build command ```nix-build '.' -A pkgname```

i updated mint 8 days ago in https://github.com/NixOS/nixpkgs/pull/130889 so its using 1_0 now
