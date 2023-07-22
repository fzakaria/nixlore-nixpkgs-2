From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostapd: possible regression in the NixOS module
Date: Sat, 22 Jul 2023 02:05:08 +0000
Message-ID: <244376.c1646379229@nixpkgs.nixlore.dev>
In-Reply-To: <244376@nixpkgs.nixlore.dev>
References: <244376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244376#issuecomment-1646379229
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is using AF_PACKET.

Le sam. 22 juil. 2023 à 03:53, Rishi Desai ***@***.***> a
écrit :

> It doesn't look like it is trying to use an AF_XXXX that is outside of
> the RestrictAddressFamily so not sure why this is failing
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/244376#issuecomment-1646376383>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRC35J45H3HPRQ4MFPTXRMXDFANCNFSM6AAAAAA2QF2RUM>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
