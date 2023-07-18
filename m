From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tp_smapi
Date: Tue, 18 Jul 2023 06:09:55 +0000
Message-ID: <243830.c1639551524@nixpkgs.nixlore.dev>
In-Reply-To: <243830@nixpkgs.nixlore.dev>
References: <243830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243830#issuecomment-1639551524
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @kirillrdy for now I can't test your commit since I'm newbie and asking you to teach me would take a lot of your time
> > Gonna stick to < 6.4 kernel and try to test commit in free time
>
> appreciate your concerns! from looking at your setup you seem to know fair bit already, and I dont mind spending some time for as long we all learn something useful
>
> you should be able to test that PR by changing `nixpkgs.url` in your flake to
>
> `github:kirillrdy/nixpkgs/tp_smapi`
>
> edit: also no rush to test this

Well that was actually easy to test! PR works!

I thought I need to use overlays to test it and I have zero experience with them for now.
