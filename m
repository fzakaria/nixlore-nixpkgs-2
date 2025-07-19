From: "Endle" <Endle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request for redis-commander (Redis management tool in Node.js)
Date: Sat, 19 Jul 2025 16:07:21 +0000
Message-ID: <202039.c3092430316@nixpkgs.nixlore.dev>
In-Reply-To: <202039@nixpkgs.nixlore.dev>
References: <202039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202039#issuecomment-3092430316
X-GitHub-Login: Endle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> here is a draft, not tested
> 
> [milahu/nur-packages@93e8f80](https://github.com/milahu/nur-packages/commit/93e8f80a4accfdacd86711cdbff9c26945c58149)

Thank you for providing a NUR file for it. Unfortunately [npmlock2nix](https://github.com/nix-community/npmlock2nix) is no longer available

https://github.com/nix-community/npmlock2nix/issues/194

While I can still run it with https://github.com/NixOS/nixpkgs/issues/202039#issuecomment-1321167062

```
# Redis server already running
nix-shell -p nodejs 
npm i redis-commander
node_modules/redis-commander/bin/redis-commander.js --redis-port xxx
firefox http://127.0.0.1:8081
```
