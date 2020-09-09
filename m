From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [20.03] go: 1.13.12 -> 1.13.15, 1.14.4 -> 1.14.8
Date: Wed, 09 Sep 2020 18:40:48 +0000
Message-ID: <97566.c689744770@nixpkgs.nixlore.dev>
In-Reply-To: <97566@nixpkgs.nixlore.dev>
References: <97566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97566#issuecomment-689744770
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok looks like there are a few breakages that I'm not sure of the right way to handle (or if they're broken without this change). I don't have time to triage further right now, but looks like it's mostly package dependency issues (broken vendoring, a QT incompatiblity)

[output.log](https://github.com/NixOS/nixpkgs/files/5197341/output.log)
