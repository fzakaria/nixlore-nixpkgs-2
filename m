From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upspin: init at unstable-2023-02-05
Date: Sun, 30 Jul 2023 16:35:40 +0000
Message-ID: <224850.rc1278589837@nixpkgs.nixlore.dev>
In-Reply-To: <224850.patch.819cbe169913@nixpkgs.nixlore.dev>
References: <224850@nixpkgs.nixlore.dev> <224850.patch.819cbe169913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224850#discussion_r1278589837
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/upspin/default.nix b/pkgs/tools/filesystems/upspin/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A global name space for storing data akin to a filesystem";
> +    homepage = "https://upspin.io";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ orthros ];
> +    platforms = platforms.linux;
> +    mainProgram = "upspin";

Not needed if this is also `pname`.
