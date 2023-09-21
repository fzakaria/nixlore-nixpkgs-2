From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidia_x11_{legacy340,legacy470}: add patches for recent kernels
Date: Thu, 21 Sep 2023 11:32:58 +0000
Message-ID: <255749.c1729386001@nixpkgs.nixlore.dev>
In-Reply-To: <255749@nixpkgs.nixlore.dev>
References: <255749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255749#issuecomment-1729386001
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@smunix Could you run the following command?

```console
nix-prefetch-url https://gist.github.com/joanbm/2ec3c512a1ac21f5f5c6b3c1a4dbef35/raw/615feaefed2de3a28bd12fe9783894b84a7c86e4/nvidia-470xx-fix-linux-6.6.patch | xargs nix hash to-sri --type sha256
```

On my machine this returns the same hash as this commit, so if you get a different result then gist is not returning the same file for you.

```console
path is '/nix/store/3i4w9912swzbp5lyc8zg9527w7ivws4m-nvidia-470xx-fix-linux-6.6.patch'
sha256-pOYlL5wYfeJsq9EX8zhn/CkNm4ZocNSns5N5pAuIuow=
```
