From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unscd: init at 0.53
Date: Tue, 01 Jun 2021 19:20:52 +0000
Message-ID: <124019.c852384421@nixpkgs.nixlore.dev>
In-Reply-To: <124019@nixpkgs.nixlore.dev>
References: <124019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124019#issuecomment-852384421
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it _does_ pick up custom nss modules, but it currently doesn't proxy all the request types that glibc nscd supports, so that might be one thing. Anyways, I'll look into it, thanks!
