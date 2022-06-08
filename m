From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.graphql-language-service-cli: init at 3.2.26
Date: Wed, 08 Jun 2022 00:48:53 +0000
Message-ID: <176463.c1149324082@nixpkgs.nixlore.dev>
In-Reply-To: <176463@nixpkgs.nixlore.dev>
References: <176463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176463#issuecomment-1149324082
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please rebase on master. I think you'll have to run `generate.sh` again, sorry:
```
error: attribute '@graphql-tools/batch-execute-8.4.9' missing

       at pkgs/development/node-packages/node-packages.nix:101405:7:

        101404|       sources."@endemolshinegroup/cosmiconfig-typescript-loader-3.0.2"
        101405|       sources."@graphql-tools/batch-execute-8.4.9"
             |       ^
        101406|       sources."@graphql-tools/delegate-8.7.10"
       Did you mean @graphql-tools/batch-execute-8.4.10?
(use '--show-trace' to show detailed location information)
```
