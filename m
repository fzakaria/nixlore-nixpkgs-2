From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wp4nix: init at 1.0.0
Date: Mon, 18 Apr 2022 21:25:51 +0000
Message-ID: <169183.c1101781668@nixpkgs.nixlore.dev>
In-Reply-To: <169183@nixpkgs.nixlore.dev>
References: <169183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169183#issuecomment-1101781668
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think I want every wordpress plugin and theme in nixpkgs, tbh. If you look at the commits our CI pushes, the churn on those is huge.

Also, I don't really recommend anyone to run wp4nix, the program, either. If you look at what it does, it causes _a lot_ of traffic for wordpress.org and having one instance of it running every day is more than enough.

I obviously can't and won't stop you from putting this package in nixpkgs, but as the upstream, these are my opinions.
Also, as @dasJ said, we're all surprised there is a tagged release and don't remember what that tag means.
