From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make setgid wrappers root-owned
Date: Sun, 03 Oct 2021 13:33:26 +0000
Message-ID: <140359.c932952377@nixpkgs.nixlore.dev>
In-Reply-To: <140359@nixpkgs.nixlore.dev>
References: <140359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140359#issuecomment-932952377
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could be a warning, rather than an assertion. Something like
>  `nobody` (`nogroup`) are an unprivileged user (group) reserved by NFS for mapping remote users that don't exist on the local system. Any other use, in particular running system daemons, is highly discouraged as it defeats the point of the user (group) being unprivileged.
