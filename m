From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: do not resolve flake path
Date: Tue, 04 Jan 2022 21:24:25 +0000
Message-ID: <153515.c1005181142@nixpkgs.nixlore.dev>
In-Reply-To: <153515@nixpkgs.nixlore.dev>
References: <153515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153515#issuecomment-1005181142
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, this should be backported to `release-21.05` and `release-21.11` since it also affects them. However to avoid the issue from #150065, in case this is merged I will wait sometime before backporting this to the respective branches.
