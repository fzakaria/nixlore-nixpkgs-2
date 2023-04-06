From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upspin: init at unstable-2023-02-05
Date: Thu, 06 Apr 2023 03:31:27 +0000
Message-ID: <224850.rc1159248046@nixpkgs.nixlore.dev>
In-Reply-To: <224850.patch.819cbe169913@nixpkgs.nixlore.dev>
References: <224850@nixpkgs.nixlore.dev> <224850.patch.819cbe169913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224850#discussion_r1159248046
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/upspin/default.nix b/pkgs/tools/filesystems/upspin/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  vendorSha256 = "sha256-Jl++FvKyqz5WFa/Eoly+UnFsoC9Qwdaizhkq6LyJ+XQ=";
> +
> +  # No upstream tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A set of protocols and reference implementations that can be used to join things like file systems and other storage services to a global name space.";

```suggestion
    description = "A set of protocols and reference implementations that can be used to join things like file systems and other storage services to a global name space";
```
This description may be a little long, it's better if you can streamline it.
