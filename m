From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Vosk offline speech recognition service
Date: Tue, 16 Aug 2022 13:23:35 +0000
Message-ID: <186917.rc946773022@nixpkgs.nixlore.dev>
In-Reply-To: <186917.patch.121c44f45ee4@nixpkgs.nixlore.dev>
References: <186917@nixpkgs.nixlore.dev> <186917.patch.121c44f45ee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186917#discussion_r946773022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/vosk-server/default.nix b/pkgs/tools/audio/vosk-server/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://alphacephei.com/vosk/server";
> +    description = "Server for highly accurate offline speech recognition using Kaldi and Vosk";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ sbruder ];
> +    platforms = platforms.unix;

```suggestion
```
that is the default
