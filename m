From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Wed, 04 Oct 2023 01:37:42 +0000
Message-ID: <197885.c1745994915@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-1745994915
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If anyone is interested in helping me add rocm support to tensorflow, here is the current WIP: [Madouura@8f667a0](https://github.com/Madouura/nixpkgs/commit/8f667a0df2a7c29a8fb4323d1524b3314cbd9068)
> 
> Hi!
> 
>     * This commit doesn't seem to be on any branch, is that right? Somehow I managed to clone it anyway.
> 
>     * I see this uses [tensorflow/tensorflow](https://github.com/tensorflow/tensorflow/) and not [ROCmSoftwarePlatform/tensorflow-upstream](https://github.com/ROCmSoftwarePlatform/tensorflow-upstream). Is that right? I heard AMD was upstreaming ROCm support into TF, but looking at it I see it's still active and there are many commits that are not in the upstream repo.

It would be preferable to use the standard `tensorflow`. That said if it doesn't work even after the update (it's been half a year) I'm working on, I think I'll make a variant in `rocmPackages`.
