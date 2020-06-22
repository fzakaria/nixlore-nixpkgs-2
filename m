From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some pitfalls from the Raspberry Pi 4 specific sd image
Date: Mon, 22 Jun 2020 17:17:40 +0000
Message-ID: <90119.c647660791@nixpkgs.nixlore.dev>
In-Reply-To: <90119@nixpkgs.nixlore.dev>
References: <90119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90119#issuecomment-647660791
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but pragmatically speaking there was no other way to get the
organization's Hydra building the images at the moment it was conceived.

Which is an argument for more monorepo, not less monorepo and more
infrastructural overhead.

On Sun, Jun 21, 2020 at 11:00 PM Samuel Dionne-Riel <
notifications@github.com> wrote:

> Because this is meant to produce an official image for a popular platform
> that is hard to get a setup.
>
> Or are you trying to mount an argument for rfcs#70 out of this? Because I
> would agree this system-specific image shouldn't be part of Nixpkgs, but
> pragmatically speaking there was no other way to get the organization's
> Hydra building the images at the moment it was conceived. In my opinion
> this is a shining example of churn that I don't want to see inside of
> Nixpkgs.
>
> Note that on the original PR adding this system I voiced my concerns
> <https://github.com/NixOS/nixpkgs/pull/68265#issuecomment-529167953>.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/90119#issuecomment-647181013>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAYB5ZSUI2NEXS6S5JYP4LLRXZYIBANCNFSM4N3AYIGA>
> .
>
