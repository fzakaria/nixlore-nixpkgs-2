From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rlaunch: init at 1.3.13
Date: Mon, 27 Sep 2021 16:53:40 +0000
Message-ID: <139411.rc716875447@nixpkgs.nixlore.dev>
In-Reply-To: <139411.patch.a4d82688b03b@nixpkgs.nixlore.dev>
References: <139411@nixpkgs.nixlore.dev> <139411.patch.a4d82688b03b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139411#discussion_r716875447
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rlaunch/default.nix b/pkgs/applications/misc/rlaunch/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    patchelf --set-rpath ${lib.makeLibraryPath buildInputs} $out/bin/rlaunch
> +  '';
> +
> +  meta = with lib; {
> +    description = "A lightweight application launcher for X11";
> +    homepage = "https://github.com/PonasKovas/rlaunch";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.danc86 ];

```suggestion
    maintainers = with maintainers; [ danc86 ];
```
