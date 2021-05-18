From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python tests executed on source instead of artifacts
Date: Tue, 18 May 2021 19:11:36 +0000
Message-ID: <123561.c843461333@nixpkgs.nixlore.dev>
In-Reply-To: <123561@nixpkgs.nixlore.dev>
References: <123561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123561#issuecomment-843461333
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is a real issue, but unfortunately there is no reliable way to do
this during a build other than patching the interpreter.

https://discuss.python.org/t/python-flag-envvar-not-to-put-current-directory-to-sys-path-but-dont-ignore-pythonpath/4235

On Tue, 18 May 2021, 20:21 DavHau, ***@***.***> wrote:

> In case you need a package to test this behavior, see #123553
> <https://github.com/NixOS/nixpkgs/pull/123553>. If you remove the preCheck,
> the tests will fail.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/123561#issuecomment-843419612>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAQHZ3YLWU5XANS36LYQBP3TOKVZTANCNFSM45DAVE7A>
> .
>
