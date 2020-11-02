From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Mon, 02 Nov 2020 18:20:35 +0000
Message-ID: <98299.c720643370@nixpkgs.nixlore.dev>
In-Reply-To: <98299@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#issuecomment-720643370
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PAM configuration are a NixOS Module concern no?  This PR does not do
anything related to NixOS modules so far; and I think the point of Doron
was that if the systemd package has homed support; then it's easier for
others to contribute a working NixOS module (including the  correct PAM
configuration).

On Mon, Nov 2, 2020 at 7:03 PM Florian Klink <notifications@github.com>
wrote:

> I'd *really* prefer if we'd first address the PAM issues mentioned by
> Archlinux, and include a test, before shipping this in master.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/98299#issuecomment-720633790>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEZNI3MFA7L7MLRPNP4AC3SN3X5LANCNFSM4RTIF2WA>
> .
>
