From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig broken in NixOS 21.11
Date: Tue, 07 Dec 2021 23:08:34 +0000
Message-ID: <149462.c988327805@nixpkgs.nixlore.dev>
In-Reply-To: <149462@nixpkgs.nixlore.dev>
References: <149462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149462#issuecomment-988327805
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is too minor bug to revert, especially since the previous versions had other bugs too. I have bisected fontconfig to the precise commit causing it so hopefully Akira will come up with a fix soon.
