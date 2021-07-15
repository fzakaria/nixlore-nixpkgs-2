From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idris2 REPL is broken
Date: Thu, 15 Jul 2021 22:20:28 +0000
Message-ID: <130310.c881048034@nixpkgs.nixlore.dev>
In-Reply-To: <130310@nixpkgs.nixlore.dev>
References: <130310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130310#issuecomment-881048034
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
import Data.List
import System

main : IO ()
main = do
  env <- getEnvironment
  putStrLn . show $ env
  putStrLn . show $ lookup "IDRIS2_PATH" env
  putStrLn . show $ lookup "IDRIS2_LIBS" env
  putStrLn . show $ lookup "IDRIS2_DATA" env
```
Run with `idris2 [file_name.idr] --exec main`
