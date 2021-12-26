From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Sun, 26 Dec 2021 11:13:01 +0000
Message-ID: <149731.rc775227918@nixpkgs.nixlore.dev>
In-Reply-To: <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r775227918
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,328 @@
> [...]
> +@dataclass
> +class Dependency:
> +    file: Path              # The file that contains the dependency
> +    name: Path              # The name of the dependency
> +    found: bool = False     # Whether it was found somewhere
> +
> +
> +def autoPatchelfFile(path: Path, runtime_deps: list[Path]) -> list[Dependency]:

```suggestion
def auto_patchelf_file(path: Path, runtime_deps: list[Path]) -> list[Dependency]:
```
