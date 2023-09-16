From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Sat, 16 Sep 2023 03:32:03 +0000
Message-ID: <252047.c1722121212@nixpkgs.nixlore.dev>
In-Reply-To: <252047@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#issuecomment-1722121212
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a go with this build in the application mode (not seerver). I am able to use the Render button with a qmd file now, which is great. Probably good enough for now. In the Render log, it appears to be using pandoc, and I'm not sure if that's to be expected, since quarto depends on pandoc under the hood.

I still see the Quarto CLI warning at the bottom of the screen. @Kupac - I thought you said this warning disappeared when you included quarto in the user bin, no?

It's late where I am, and I'll have a closer look tomorrow after some sleep.
