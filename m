From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: pkgs.pkgconfig -> pkgs.pkg-config, move pkgconfig to alias.nix
Date: Tue, 19 Jan 2021 05:17:30 +0000
Message-ID: <109887.c762607140@nixpkgs.nixlore.dev>
In-Reply-To: <109887@nixpkgs.nixlore.dev>
References: <109887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109887#issuecomment-762607140
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer What command did you run to do this? I did the following to ensure it only affected Nix files.

```ShellSession
$ git ls-files | grep -E ".*nix" | xargs sed -i '' -E "s#pkgconfig#pkg-config#g"  
```
