From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] civo: 1.0.41 -> 1.0.45
Date: Sat, 19 Nov 2022 06:05:10 +0000
Message-ID: <201788.c1320812619@nixpkgs.nixlore.dev>
In-Reply-To: <201788@nixpkgs.nixlore.dev>
References: <201788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201788#issuecomment-1320812619
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sikmir can you post the build logs? It built fine for me on x86_64-darwin.

```
error: builder for '/nix/store/wfr4cm3w4pgzpzy5n9jq7z81vyl1gd90-civo-1.0.42-go-modules.drv' failed with exit code 1;
       last 10 log lines:
       > github.com/civo/cli/common imports
       >     github.com/google/go-github/github: github.com/google/go-github@v17.0.0+incompatible: Get "https://proxy.golang.org/github.com/google/go-github/@v/v17.0.0+incompatible.zip": x509: OSStatus -26276
       > github.com/civo/cli/common imports
       >        github.com/tcnksm/go-latest: github.com/tcnksm/go-latest@v0.0.0-20170313132115-e3007ae9052e: Get "https://proxy.golang.org/github.com/tcnksm/go-latest/@v/v0.0.0-20170313132115-e3007ae9052e.zip": x509: OSStatus -26276
       > github.com/civo/cli/config imports
       >   github.com/mitchellh/go-homedir: github.com/mitchellh/go-homedir@v1.1.0: Get "https://proxy.golang.org/github.com/mitchellh/go-homedir/@v/v1.1.0.zip": x509: OSStatus -26276
       > github.com/civo/cli/utility imports
       >      github.com/olekukonko/tablewriter: github.com/olekukonko/tablewriter@v0.0.4: Get "https://proxy.golang.org/github.com/olekukonko/tablewriter/@v/v0.0.4.zip": x509: OSStatus -26276
       > github.com/civo/cli/utility imports
       >        golang.org/x/crypto/ssh: golang.org/x/crypto@v0.0.0-20210817164053-32db794688a5: Get "https://proxy.golang.org/golang.org/x/crypto/@v/v0.0.0-20210817164053-32db794688a5.zip": x509: OSStatus -26276
       For full logs, run 'nix log /nix/store/wfr4cm3w4pgzpzy5n9jq7z81vyl1gd90-civo-1.0.42-go-modules.drv'.
```
