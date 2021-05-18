From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bootstrap tools for aarch64-darwin and add to supportedSystems
Date: Tue, 18 May 2021 19:15:50 +0000
Message-ID: <123557.c843464153@nixpkgs.nixlore.dev>
In-Reply-To: <123557@nixpkgs.nixlore.dev>
References: <123557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123557#issuecomment-843464153
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're going for tier-3 I think we should remove it from `supportedSystems`. If we're going for tier-2 we'll need to get builders for it for ofborg. x86-64-darwin is currently listed at tier-2, but I think practically considered to be tier-1.
