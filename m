From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia prime offload does not seem to work with wayland
Date: Fri, 12 Feb 2021 13:22:44 +0000
Message-ID: <90152.c778192412@nixpkgs.nixlore.dev>
In-Reply-To: <90152@nixpkgs.nixlore.dev>
References: <90152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90152#issuecomment-778192412
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bryanasdev000 I followed your steps and I can agree that there is an issue with the way gdm starts. On switch to lightdm and rebooting nvidia-smi works
> ![Screenshot from 2021-02-12 15-07-38](https://user-images.githubusercontent.com/47824004/107753262-da71e380-6d45-11eb-9813-9baffed6dfc4.png)
> Then on switching to gdm without restarting I got a black screen I used `systemctl isolate` logged in and nvidia was still working
> ![Screenshot from 2021-02-12 15-13-23](https://user-images.githubusercontent.com/47824004/107753471-1e64e880-6d46-11eb-83c0-e45ba60b290f.png)
> I'd say if you wan't to close this issue you can but it also might be possible that issues that cause it to fail to work on Xorg might also be the reason for Wayland.
> EDIT:-
> I'm on master branch [50d3401](https://github.com/NixOS/nixpkgs/commit/50d34017c234ac075298658c77817499aa713d58)

Thanks for testing!

As for Wayland one way to confirm once and for all would be to try another DM with Sway or something, at first NVIDIA does not mention ANY support for PRIME in Wayland, even the very base support for Wayland is full of controversies.
