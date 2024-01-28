From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: openFirewall option
Date: Sun, 28 Jan 2024 13:31:18 +0000
Message-ID: <245202.c1913597832@nixpkgs.nixlore.dev>
In-Reply-To: <245202@nixpkgs.nixlore.dev>
References: <245202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245202#issuecomment-1913597832
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm not sure if I like this or not. To me, it's like a default to run web services behind a reverse proxy. But I'm fine with adding it if others see a use-case in it.
> 
> I am thinking the same and I don't think we should promote running paperless without it.

Is paperless a special case? Because if not, I think we should leave it up to end users whether they want to access the service via a reverse proxy or not (and have a convenient openFirewall option to go along with it).

I suggest we merge, because `openFirewall` is a common and convenient option to have for services on NixOS.
