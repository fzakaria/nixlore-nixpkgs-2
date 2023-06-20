From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fscan: init at 1.8.2
Date: Tue, 20 Jun 2023 19:13:27 +0000
Message-ID: <238503.rc1235719181@nixpkgs.nixlore.dev>
In-Reply-To: <238503.patch.4311235c6990@nixpkgs.nixlore.dev>
References: <238503@nixpkgs.nixlore.dev> <238503.patch.4311235c6990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238503#discussion_r1235719181
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fscan/default.nix b/pkgs/tools/security/fscan/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "fscan";
> +  version = "1.8.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "shadow1ng";
> +    repo = "fscan";
> +    rev = "${version}";
> +    sha256 = "sha256-PbhCKIr7qy4/hzx3TC7lnrQQw8rlUlprAbHdKdxgVuY=";

```suggestion
    hash = "sha256-PbhCKIr7qy4/hzx3TC7lnrQQw8rlUlprAbHdKdxgVuY=";
```
