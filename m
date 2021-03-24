From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepspeech: init at 0.9.3
Date: Wed, 24 Mar 2021 17:07:01 +0000
Message-ID: <117416.rc600686597@nixpkgs.nixlore.dev>
In-Reply-To: <117416.patch.8af9c0c4206f@nixpkgs.nixlore.dev>
References: <117416@nixpkgs.nixlore.dev> <117416.patch.8af9c0c4206f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117416#discussion_r600686597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/deepspeech/default.nix b/pkgs/misc/deepspeech/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    install -D deepspeech $out/bin/deepspeech
> +    install -D deepspeech.h $out/include/deepspeech.h
> +    install -D libdeepspeech.so $out/lib/libdeepspeech.so
> +  '';
> +
> +  meta = with lib; {
> +    homepage = https://github.com/mozilla/DeepSpeech;
> +    description = "Open source embedded (offline, on-device) speech-to-text engine which can run in real time on devices ranging from a Raspberry Pi 4 to high power GPU servers.";

```suggestion
    description = "Open source embedded (offline, on-device) speech-to-text engine which can run in real time on devices";
```

I shortened it a bit because it was quite long.
