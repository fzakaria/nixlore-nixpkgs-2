From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.generator-code: drop
Date: Mon, 08 Sep 2025 03:30:12 +0000
Message-ID: <257030.c3264455777@nixpkgs.nixlore.dev>
In-Reply-To: <257030@nixpkgs.nixlore.dev>
References: <257030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257030#issuecomment-3264455777
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was never meant to have an executable; this would've been used by the `yo` CLI (as the original PR mentioned).

Because this package no longer exists, trying to follow https://code.visualstudio.com/api/get-started/your-first-extension for vscode extension dev results in
```
$ yo code                                                                                                           
Error code 

You don't seem to have a generator with the name “generator-code” installed.
But help is on the way:

You can see available generators via npm search yeoman-generator or via http://yeoman.io/generators/. 
Install them with npm install generator-code.

To see all your installed generators run yo --generators. Adding the --help option will also show subgenerators. 

If yo cannot find the generator, run yo doctor to troubleshoot your system.
```

Though with the `nodePackages` deprecation it'll have to be rewritten anyway :shrug:
