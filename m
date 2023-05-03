From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dra-cla: init at 2023-03-10
Date: Wed, 03 May 2023 08:08:52 +0000
Message-ID: <229504.rc1183366565@nixpkgs.nixlore.dev>
In-Reply-To: <229504.patch.63c4d4328d38@nixpkgs.nixlore.dev>
References: <229504@nixpkgs.nixlore.dev> <229504.patch.63c4d4328d38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229504#discussion_r1183366565
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/dra-cla/default.nix b/pkgs/applications/video/dra-cla/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath [ gnugrep gnused curl fzf mpv aria2 openssl ]}
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/CoolnsX/dra-cla";
> +    description = " A cli tool to browse and play korean drama, chinese drama Resources";

```suggestion
    description = "A cli tool to browse and play korean drama, chinese drama Resources";
```
