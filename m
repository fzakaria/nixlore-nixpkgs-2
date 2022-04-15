From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] graalvmXX-ee: remove; graalvmXX-ce: remove Ruby/Python/WASM support
Date: Fri, 15 Apr 2022 20:24:48 +0000
Message-ID: <168816.c1100377509@nixpkgs.nixlore.dev>
In-Reply-To: <168816@nixpkgs.nixlore.dev>
References: <168816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168816#issuecomment-1100377509
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:
```
nix path-info -S /nix/store/sc9vbxw116p9pa0knh0cq7nwzrwq5sya-graalvm11-ce -h
/nix/store/sc9vbxw116p9pa0knh0cq7nwzrwq5sya-graalvm11-ce	  1.9G
```

After:
```
$ nix path-info -S ./result -h
/nix/store/nc8j52ykqbnx7gqi9p0rcq45mp8i9x68-graalvm11-ce-22.0.0.2	  1.5G
```
