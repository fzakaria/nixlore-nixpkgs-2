From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Tweak nginx config for Let's Encrypt ACME challenges
Date: Thu, 20 Oct 2022 14:55:24 +0000
Message-ID: <195745.c1285688066@nixpkgs.nixlore.dev>
In-Reply-To: <195745@nixpkgs.nixlore.dev>
References: <195745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195745#issuecomment-1285688066
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we change comment to this variant?:
```
# Rule for legitimate ACME Challenge requests (like /.well-known/acme-challenge/xxxxxxxxx)
# We use ^~ here, so that we don't check other regexes.
```
