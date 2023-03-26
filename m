From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Assert that fish configuration is enabled if any user has fish as their shell
Date: Sun, 26 Mar 2023 12:39:14 +0000
Message-ID: <211603.c1484084660@nixpkgs.nixlore.dev>
In-Reply-To: <211603@nixpkgs.nixlore.dev>
References: <211603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211603#issuecomment-1484084660
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's definitely a good argument to perform a revert of this PR or at
least transform it in a warning.
Or expose a new option "I know what I'm doing".

Le dim. 26 mars 2023 à 09:55, gilice ***@***.***> a écrit :

> This is an issue for me, too. The zsh config programs.zsh.enable does is
> ridiculously slow (makes shell startup about 250ms on my potato pc), so I
> don't use that.
>
> I know what I am doing, and am willing to take the risk for performance
> .How can I disable this?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/211603#issuecomment-1484023568>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRH73JNJBTAHQLCDLYLW5776XANCNFSM6AAAAAAUARLREE>
> .
> You are receiving this because you modified the open/close state.Message
> ID: ***@***.***>
>
