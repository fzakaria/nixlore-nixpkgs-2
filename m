From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Tweak nginx config for Let's Encrypt ACME challenges
Date: Thu, 20 Oct 2022 14:33:07 +0000
Message-ID: <195745.c1285655020@nixpkgs.nixlore.dev>
In-Reply-To: <195745@nixpkgs.nixlore.dev>
References: <195745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195745#issuecomment-1285655020
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then need replace in PR:
> 
> ```
>           location ^~ /.well-known/acme-challenge {
> ```
> 
> to
> 
> ```
>           location ^~ /.well-known/acme-challenge/ {
> ```

Done.
