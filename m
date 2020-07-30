From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri: 1.1 -> 1.1.1
Date: Thu, 30 Jul 2020 15:55:30 +0000
Message-ID: <94110.c666483882@nixpkgs.nixlore.dev>
In-Reply-To: <94110@nixpkgs.nixlore.dev>
References: <94110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94110#issuecomment-666483882
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you give a pointer? I have looked at the source, maybe I missed
something.

On Wed, Jul 29, 2020 at 1:57 AM zowoq <notifications@github.com> wrote:

> The overrideAttrs is necessary because buildRustPackage does not
> allow adding outputs.
>
> buildRustPackage does allow outputs?
>
> —
> You are receiving this because you modified the open/close state.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/94110#issuecomment-665353252>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAYB5ZWDFJMAJ6ALM6X4433R55QXJANCNFSM4PK7FOBA>
> .
>
