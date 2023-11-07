From: "becknik" <becknik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vscode-extensions.vadimcn.vscode-lldb
Date: Tue, 07 Nov 2023 22:14:15 +0000
Message-ID: <241235.c1800275323@nixpkgs.nixlore.dev>
In-Reply-To: <241235@nixpkgs.nixlore.dev>
References: <241235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241235#issuecomment-1800275323
X-GitHub-Login: becknik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a mac-only issue...

Here a my build log following OPs example: [gist](https://gist.github.com/becknik/cee851ab390cf20eaf293b20c8b1da84)

#### Metadata

```bash
$ nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-darwin"`
 - host os: `Darwin 23.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/jbecker/.nix-defexpr/channels/nixpkgs`
```

I worked around this by disabling the installation of all plugins atm...
