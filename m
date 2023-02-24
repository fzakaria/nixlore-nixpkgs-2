From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: init at 1.8.0
Date: Fri, 24 Feb 2023 22:10:05 +0000
Message-ID: <217135.c1444585783@nixpkgs.nixlore.dev>
In-Reply-To: <217135@nixpkgs.nixlore.dev>
References: <217135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217135#issuecomment-1444585783
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Turned out to be a firewall issue: disabling all firewalling makes it work in both directions NixOS<->iOS!
>
> Sounds to me like we want a nixos module named programs.localsend

I'm not sure, 53317 is just a default port, but user can change it in the settings.
