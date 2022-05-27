From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openldap: 2.4.58 -> 2.6.2
Date: Fri, 27 May 2022 22:47:32 +0000
Message-ID: <173439.c1140086668@nixpkgs.nixlore.dev>
In-Reply-To: <173439@nixpkgs.nixlore.dev>
References: <173439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173439#issuecomment-1140086668
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

argon2 shouldn't need a module anymore, I think. The 2.5 changelog says:
```
        * New password hashing module
            - argon2
```
and we pass `--enable-argon2`. idk how this works, tbh.
