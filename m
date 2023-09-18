From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Mon, 18 Sep 2023 04:42:09 +0000
Message-ID: <252047.c1722746664@nixpkgs.nixlore.dev>
In-Reply-To: <252047@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#issuecomment-1722746664
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exactly! The pandoc part is using a session constant, which somehow sets
the rstudio_pandoc env var, which can then be overridden by the user. But I
couldn't figure out how to do the same for quarto. Code looks similar, but
env var doesn't exist. I agree that it would be more appropriate that way.

Justin Bedő ***@***.***> ezt írta (időpont: 2023. szept. 18.,
Hét 5:24):

> It's not quite right yet, but I haven't figured it out. I don't think the
> wrapper should be needed if the session constants work properly. I've been
> working on it today but it's slow going as builds take a while.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/252047#issuecomment-1722703765>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AB6X6OK3POL234F2HBAMER3X265HNANCNFSM6AAAAAA4CA3TXM>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
