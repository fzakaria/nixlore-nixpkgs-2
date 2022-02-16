From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volk: fix build for apple silicon
Date: Wed, 16 Feb 2022 11:13:42 +0000
Message-ID: <160152.c1041378711@nixpkgs.nixlore.dev>
In-Reply-To: <160152@nixpkgs.nixlore.dev>
References: <160152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160152#issuecomment-1041378711
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI Volk 2.5.1 was recently released that allows for either an external `cpu_features` or the internal version, updated so-as to not require this patch. 

Ah nice!  I think we have a PR for updating volk somewhere. I know that `cpu_features` upstream has been working to add M1 support, have they got enough to now build volk?
