From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colima: init at 0.2.2
Date: Sun, 12 Dec 2021 02:39:47 +0000
Message-ID: <150282.rc767215003@nixpkgs.nixlore.dev>
In-Reply-To: <150282.patch.c6a47ceb9254@nixpkgs.nixlore.dev>
References: <150282@nixpkgs.nixlore.dev> <150282.patch.c6a47ceb9254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150282#discussion_r767215003
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +      --bash <($out/bin/colima completion bash) \
> +      --fish <($out/bin/colima completion fish) \
> +      --zsh <($out/bin/colima completion zsh)
> +  '';
> +
> +  meta = with lib; {
> +    description = "Container runtimes on MacOS with minimal setup";
> +    license = licenses.mit;

```suggestion
    description = "Container runtimes on MacOS with minimal setup";
    homepage = "https://github.com/abiosoft/colima";
    license = licenses.mit;
```
