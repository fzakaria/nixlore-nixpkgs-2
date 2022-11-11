From: "Tchekda" <Tchekda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bird-lg: fix proxy service script
Date: Fri, 11 Nov 2022 08:28:06 +0000
Message-ID: <190901.c1311384840@nixpkgs.nixlore.dev>
In-Reply-To: <190901@nixpkgs.nixlore.dev>
References: <190901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190901#issuecomment-1311384840
X-GitHub-Login: Tchekda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not sure how to submit bug report but the syntax for bird-lg-go should be something like this, according to [xddxdd/bird-lg-go](https://github.com/xddxdd/bird-lg-go#frontend): `./frontend \ --servers="Gigs<gigsgigscloud>,Hostdare<hostdare>" \ --domain=dn42.lantian.pub`
>
> arguments shall be followed by the `=` sign and parameters shall be enclosed in quotation marks `" "`.
>
> The service script has arguments followed by whitespace and parameters are not in quotation marks.

Will fix that, thx for the report
