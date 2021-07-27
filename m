From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpodder: Crash and coredump when trying to import OPML file
Date: Tue, 27 Jul 2021 17:19:01 +0000
Message-ID: <131558.c887689884@nixpkgs.nixlore.dev>
In-Reply-To: <131558@nixpkgs.nixlore.dev>
References: <131558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131558#issuecomment-887689884
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it is Python package, it needs strictDeps false

On Tue, 27 Jul 2021, 18:50 Jörg Thalheim, ***@***.***> wrote:

> Yeah but gtk3 is already in propagatedBuildInputs so something is off
> here with wrapGAppsHook
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/131558#issuecomment-887670771>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFMEY66HPSWCGRLFA47W23TZ3PTVANCNFSM5A7URZJQ>
> .
>
