From: "dnalor123" <dnalor123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Vite
Date: Fri, 12 Apr 2024 12:44:38 +0000
Message-ID: <180966.c2051692457@nixpkgs.nixlore.dev>
In-Reply-To: <180966@nixpkgs.nixlore.dev>
References: <180966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180966#issuecomment-2051692457
X-GitHub-Login: dnalor123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More recent versions of vite (>=5) now fail, even when installed with `npm`:
```
$ vite
/home/dnalor/y/node_modules/.pnpm/rollup@4.14.2/node_modules/rollup/dist/native.js:59
                throw new Error(
                      ^

Error: Cannot find module @rollup/rollup-linux-x64-musl. npm has a bug related to optional dependencies (https://github.com/npm/cli/issues/4828). Please try `npm i` again after removing both package-lock.json and node_modules directory.
```
