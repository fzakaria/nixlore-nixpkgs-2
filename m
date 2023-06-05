From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2022 -> 2023
Date: Mon, 05 Jun 2023 20:05:49 +0000
Message-ID: <222142.c1577403215@nixpkgs.nixlore.dev>
In-Reply-To: <222142@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142#issuecomment-1577403215
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi,
> 
> What's the status of this PR ?

With #223261 merged, updating to texlive 2023 should be possible now with CTAN or the historic mirror as the first source and texlive.info as a secondary backup source.

I'd love if we could get the bin containers in first (#225503) as this would make the luametatex/context stuff a lot less hacky.

The "problems with texlive-2023" reports on the texlive mailing list have toned down now and I've been using texlive-2023 without issue using a [flake](https://github.com/apfelkuchen6/texnix) for some time now, so I think updating should not cause too many issues.
