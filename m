From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: Use explicit setup subcommand
Date: Wed, 28 Sep 2022 06:29:40 +0000
Message-ID: <193152.c1260448240@nixpkgs.nixlore.dev>
In-Reply-To: <193152@nixpkgs.nixlore.dev>
References: <193152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193152#issuecomment-1260448240
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not too fond of Hungarian notation but we have had issues in the past
where the project contained a build directory so changing it is a good
idea.

On Wed, 28 Sep 2022, 08:06 Eli Schwartz, ***@***.***> wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/development/tools/build-managers/meson/setup-hook.sh
> <https://github.com/NixOS/nixpkgs/pull/193152#discussion_r981979588>:
>
> > @@ -20,7 +20,7 @@ mesonConfigurePhase() {
>
>      echo "meson flags: $mesonFlags ${mesonFlagsArray[@]}"
>
> -    meson build $mesonFlags "${mesonFlagsArray[@]}"
> +    meson setup build $mesonFlags "${mesonFlagsArray[@]}"
>
> I'm also a personal fan of meson setup builddir/, truth be told.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/193152#discussion_r981979588>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFMEY42XVQB4YQPTGMEWKTWAPN7PANCNFSM6AAAAAAQWQR3E4>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
