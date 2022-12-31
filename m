From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanjuuni: init at 0.2
Date: Sat, 31 Dec 2022 20:29:13 +0000
Message-ID: <208462.rc1059677588@nixpkgs.nixlore.dev>
In-Reply-To: <208462.patch.10b497b1ea1d@nixpkgs.nixlore.dev>
References: <208462@nixpkgs.nixlore.dev> <208462.patch.10b497b1ea1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208462#discussion_r1059677588
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/sanjuuni/default.nix b/pkgs/tools/graphics/sanjuuni/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/MCJack123/sanjuuni";
> +    description = "A command-line tool that converts images and videos into a format that can be displayed in ComputerCraft";
> +    maintainers = [maintainers.tomodachi94];
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Plus;
```
