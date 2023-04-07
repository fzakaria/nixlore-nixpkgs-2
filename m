From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: init at unstable-2023-04-06
Date: Fri, 07 Apr 2023 10:25:23 +0000
Message-ID: <225058.rc1160610643@nixpkgs.nixlore.dev>
In-Reply-To: <225058.patch.365667008db0@nixpkgs.nixlore.dev>
References: <225058@nixpkgs.nixlore.dev> <225058.patch.365667008db0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225058#discussion_r1160610643
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/llama-cpp/default.nix b/pkgs/tools/misc/llama-cpp/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +        --add-flags "$f"
> +    done
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Port of Facebook's LLaMA model in C/C";

"in C/C"  -> "in C/C++" ?
