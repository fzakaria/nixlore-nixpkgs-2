From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] task-keeper: init at 0.12.2
Date: Thu, 24 Oct 2024 07:52:40 +0000
Message-ID: <236516.rc1814456967@nixpkgs.nixlore.dev>
In-Reply-To: <236516.patch.4f9b9c0e5d59@nixpkgs.nixlore.dev>
References: <236516@nixpkgs.nixlore.dev> <236516.patch.4f9b9c0e5d59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236516#discussion_r1814456967
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/task-keeper/default.nix b/pkgs/tools/misc/task-keeper/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  cargoLock = {
> +    lockFile = "${src}/Cargo.lock";
> +  };
> +  doCheck = false; # tests depend on many packages (java, node, python, sbt, ...) - which I'm not currently willing to set up 😅
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/linux-china/task-keeper";
> +    description = "A cli to manage tasks from different task runners or package managers";

```suggestion
    description = "CLI to manage tasks from different task runners or package managers";
```
