From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2021-10-15
Date: Fri, 29 Oct 2021 15:38:43 +0000
Message-ID: <141684.c954841661@nixpkgs.nixlore.dev>
In-Reply-To: <141684@nixpkgs.nixlore.dev>
References: <141684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141684#issuecomment-954841661
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vast majority of these seem to be caused by python-jedi and librsvg
being broken.

On Fri, Oct 29, 2021 at 11:12 AM Vladimír Čunát ***@***.***>
wrote:

> aarch64-darwin has over 2k regressions (transitively), so it would be nice
> if someone looked into the biggest causes:
> https://hydra.nixos.org/eval/1716865?compare=nixpkgs-unstable-aarch64-darwin
>
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/141684#issuecomment-954823564>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAOFU2Q42UKJO7ZTAONHRULUJLBYVANCNFSM5GAYWEUA>
> .
>
--

-Tristan
