From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpt2tc: init at 2020-12-30
Date: Sun, 14 Mar 2021 16:13:54 +0000
Message-ID: <116287.rc593923947@nixpkgs.nixlore.dev>
In-Reply-To: <116287.patch.fab960816311@nixpkgs.nixlore.dev>
References: <116287@nixpkgs.nixlore.dev> <116287.patch.fab960816311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116287#discussion_r593923947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gpt2tc/default.nix b/pkgs/tools/text/gpt2tc/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    runHook preInstall
> +
> +    install -D -m755 -t $out/bin gpt2tc
> +    install -T -m755 download_model.sh $out/bin/gpt2-download-model
> +    install -T -m755 gpt2convert.py $out/bin/gpt2-convert
> +
> +    install -D -m644 -t $out/share/gpt2tc \
> +      readme.txt gpt2vocab.txt Changelog

```suggestion
    install -D -m644 -t $out/share/gpt2tc readme.txt gpt2vocab.txt Changelog
```
