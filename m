From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] burpsuite: 2023.7.2 -> 2023.10.2.4, add Professional Edition
Date: Mon, 11 Sep 2023 13:29:41 +0000
Message-ID: <251397.c1713888063@nixpkgs.nixlore.dev>
In-Reply-To: <251397@nixpkgs.nixlore.dev>
References: <251397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251397#issuecomment-1713888063
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be documented in the NixOS wiki, but I am not sure if it has any place in nixpkgs.

More generally, this seems to hint at the fact more purity is necessary in the wrapper or there's a polluting external environment in the non-NixOS system.

It is hardly actionable on our side unless the pollution in question can be isolated.
