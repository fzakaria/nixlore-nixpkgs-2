From: "NicolasGuilloux" <NicolasGuilloux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skipper: init at 3.2.25.1701
Date: Wed, 17 Mar 2021 08:29:15 +0000
Message-ID: <99233.c800895470@nixpkgs.nixlore.dev>
In-Reply-To: <99233@nixpkgs.nixlore.dev>
References: <99233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99233#issuecomment-800895470
X-GitHub-Login: NicolasGuilloux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SuperSandro2000 

Sorry for the delay. I was pretty busy and I completely forgot to fix your feedbacks :(
Anyway, I fixed what you asked, except the `postFixup`. I don't know why it fails if I remove it. I though the hook added in the `nativeBuildInputs` would take care of that.

Anyway, about the package itself, I added a `.desktop` entry. Tell me if there is a better way of doing it.
I also updated the package to the latest version.

Cheers! :D
