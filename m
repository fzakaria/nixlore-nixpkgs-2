From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2022 -> 2023
Date: Mon, 20 Mar 2023 22:17:19 +0000
Message-ID: <222142.c1477015726@nixpkgs.nixlore.dev>
In-Reply-To: <222142@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142#issuecomment-1477015726
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe that breaks find-tarballs, which only tries the first mirror and gives up if it doesn't work. And this is where find-tarballs would be most useful! Otherwise I would have proposed to always keep CTAN before texlive.info. The right answer, of course, would be to fix find-tarballs (and maybe it is already fixed, I haven't checked!).

You're right, find-tarballls still only checks the first url.

> This is also an important point. Just today, there were three reports of TL2023 breakage on the tex-live mailing lists, so we should probably skip 2023 for 23.05 at least.

Let's just update to texlive-2022-final for now until we figure out a better way to do this. I'd still very much appreciate a somewhat modern version of texlive in nixpkgs. There must be a better solution than almost waiting a full year.
