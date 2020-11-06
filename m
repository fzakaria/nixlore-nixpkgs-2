From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode.fhs: add buildFHSUserEnv wrapped version
Date: Fri, 06 Nov 2020 05:10:22 +0000
Message-ID: <99968.c722823429@nixpkgs.nixlore.dev>
In-Reply-To: <99968@nixpkgs.nixlore.dev>
References: <99968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99968#issuecomment-722823429
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Latest commit has resolved the `zinputrc` error, but still Git is not found. I do have my ZSH aliases though.
> 
> how do you have git installed?
> 
> I have it configured through home-manager, and it's able to be found

In home manager config in `configuration.nix`:
```
programs.git.enable = true;
```
