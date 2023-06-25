From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php83: init at 8.3.0alpha2
Date: Sun, 25 Jun 2023 16:14:48 +0000
Message-ID: <239151.c1606146945@nixpkgs.nixlore.dev>
In-Reply-To: <239151@nixpkgs.nixlore.dev>
References: <239151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239151#issuecomment-1606146945
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So PHP builds fine, the FPM test works fine... However, Apache is quite
broken.

I just get this stack trace: http://ix.io/4z3v ending in a core dump. To me
this seems like an upstream issue, however I'm not sure about that. It's
just a hunch.

On Sat, Jun 24, 2023, 18:41 Pol Dellaiera ***@***.***> wrote:

> @GrahamcOfBorg <https://github.com/GrahamcOfBorg> build php81 php82 php83
> @GrahamcOfBorg <https://github.com/GrahamcOfBorg> test php81 php82 php83
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/239151#issuecomment-1605632566>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AADQZEWXCZUKOJXAH56G3YLXM4KCDANCNFSM6AAAAAAZP6AMBQ>
> .
> You are receiving this because your review was requested.Message ID:
> ***@***.***>
>
