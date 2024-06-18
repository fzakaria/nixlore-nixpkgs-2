From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: OpenAL fails to initialize, no audio in-game
Date: Tue, 18 Jun 2024 19:57:04 +0000
Message-ID: <206378.c2176855158@nixpkgs.nixlore.dev>
In-Reply-To: <206378@nixpkgs.nixlore.dev>
References: <206378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206378#issuecomment-2176855158
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm... I can't 

> @lambdadog I just tried this and it didn't work for me, in fact it just makes Minecraft instantly crash with
> 
> ```
> java: alsa-oss.c:313: open64: Assertion `fds[fd] == NULL' failed.
> Process crashed with exitcode 6.
> ```
> 
> ... I wasn't having issues before with the audio for a long while up until [I updated my flake to address that xz backdoor](https://github.com/NovaViper/NixConfig/commit/8c54cb61aa2938e5279a2880c5ed1160d3ce8d66); now the sound isn't work at all for Minecraft with the same error. I'm completely unsure what exactly is causing the problem but trying the `alas-oss` solution didn't work for me 😓
> 
> EDIT: I got it fixed! I had to tell PrismLauncher to update the Java path, doing so fixed the issues!

sadly this didn't work for me.
I chose the `1.17` version with the `/nix/store` but also the `java` path version doesn't work either.

![image](https://github.com/NixOS/nixpkgs/assets/50843046/9bb2373b-1109-4ae7-9d8c-f65513358a53)

I'm on 24.04 stable.
