From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Mon, 02 Nov 2020 18:37:10 +0000
Message-ID: <102306.c720651797@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#issuecomment-720651797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ I think you are listing every package that does not build on darwin right now. I don't think my changes can break anything in darwin other than python things depending on pyobjc. The addition of new framework dependencies should just work. ™️ 

@veprbl Can I just rebase on staging and change the target branch or what is the correct way to do this?
