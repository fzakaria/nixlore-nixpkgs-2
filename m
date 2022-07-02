From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] colima: 0.4.2 -> 0.4.4
Date: Sat, 02 Jul 2022 17:21:57 +0000
Message-ID: <179522.rc912383145@nixpkgs.nixlore.dev>
In-Reply-To: <179522.rc911875853@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev> <179522.rc911875853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522#discussion_r912383145
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -1,54 +1,66 @@
> [...]
>    meta = with lib; {
> -    description = "Container runtimes on MacOS with minimal setup";
> +    description = "Container runtimes on MacOS (and Linux) with minimal setup";
>      homepage = "https://github.com/abiosoft/colima";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ aaschmid ];
> +    mainProgram = "colima";
> +    platforms = [ "aarch64-linux" "aarch64-darwin" "x86_64-linux" "x86_64-darwin" ];

@Atemu Did you see my latest commit 10 hours ago https://github.com/NixOS/nixpkgs/commit/62b5ad1363dc5a70edf1a630ca0939ab2b0c6a2f?
