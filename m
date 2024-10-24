From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tg_history_dumper: init at unstable-2022-06-29
Date: Thu, 24 Oct 2024 06:34:32 +0000
Message-ID: <199942.rc1814348554@nixpkgs.nixlore.dev>
In-Reply-To: <199942.patch.4b7d50c3e37b@nixpkgs.nixlore.dev>
References: <199942@nixpkgs.nixlore.dev> <199942.patch.4b7d50c3e37b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199942#discussion_r1814348554
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tg_history_dumper/default.nix b/pkgs/tools/misc/tg_history_dumper/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    substituteInPlace main.go \
> +      --replace "os.Executable()" "os.Getwd()"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Exports messages and media from Telegram dialogs, groups and channels";
> +    homepage = "https://github.com/3bl3gamer/tg_history_dumper";
> +#    license = licenses.asl20;

```suggestion
   license = licenses.mit;
```
