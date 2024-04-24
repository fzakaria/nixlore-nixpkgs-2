From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflogs: init at 8.3.42
Date: Wed, 24 Apr 2024 21:36:58 +0000
Message-ID: <248403.rc1578547243@nixpkgs.nixlore.dev>
In-Reply-To: <248403.patch.594f743d981b@nixpkgs.nixlore.dev>
References: <248403@nixpkgs.nixlore.dev> <248403.patch.594f743d981b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248403#discussion_r1578547243
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/fflogs/package.nix b/pkgs/by-name/ff/fflogs/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "An application for uploading Final Fantasy XIV combat logs to fflogs.com";
> +    homepage = "https://www.fflogs.com/client/download";
> +    downloadPage = "https://github.com/RPGLogs/Uploaders-fflogs/releases/latest";
> +    license = licenses.unfree; # no license listed
> +    mainProgram = "fflogs-${version}";

```suggestion
    mainProgram = "fflogs";
```
