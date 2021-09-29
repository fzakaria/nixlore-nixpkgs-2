From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Wed, 29 Sep 2021 14:01:11 +0000
Message-ID: <139887.rc718546933@nixpkgs.nixlore.dev>
In-Reply-To: <139887.rc718541954@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev> <139887.rc718541954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#discussion_r718546933
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -1,115 +1,183 @@
> [...]
>      repo = "rstudio";
>      rev = "v${version}";
> -    sha256 = "1n67fa357v51j3z1ma8v2ydfsx3y8n10k2svmfcf4mdzsi8w0kc5";
> +    sha256 = "sha256-9c1bNsf8kJjpcZ2cMV/pPNtXQkFOntX29a1cdnXpllE=";
>    };
>  
> +  nativeBuildInputs = [
> +    cmake

https://src.fedoraproject.org/rpms/rstudio/blob/rawhide/f/rstudio.spec#_69
https://src.fedoraproject.org/rpms/rstudio/blob/rawhide/f/rstudio.spec#_193

without qmake 
```
CMake Error at src/cpp/desktop/CMakeLists.txt:96 (message):
  Did not find supported Qt SDK
```
