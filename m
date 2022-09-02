From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Vite
Date: Fri, 02 Sep 2022 17:03:25 +0000
Message-ID: <180966.c1235726312@nixpkgs.nixlore.dev>
In-Reply-To: <180966@nixpkgs.nixlore.dev>
References: <180966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180966#issuecomment-1235726312
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

usually vite is installed locally in `node_modules`

```
nix-shell -p nodejs

node --version

npm i -g pnpm

pnpm --version

cd $(mktemp -d)

pnpm init

pnpm i -D vite

ls node_modules/vite/

npx vite --clearScreen=false
```

see also https://vitejs.dev/guide/#scaffolding-your-first-vite-project
