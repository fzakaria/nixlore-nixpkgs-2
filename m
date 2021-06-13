From: "Ashe" <Ashe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdvlk-2021.q2.4 - chrono:995:42: internal compiler error: Segmentation fault
Date: Sun, 13 Jun 2021 07:41:55 +0000
Message-ID: <126663.c860168305@nixpkgs.nixlore.dev>
In-Reply-To: <126663@nixpkgs.nixlore.dev>
References: <126663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126663#issuecomment-860168305
X-GitHub-Login: Ashe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it working in the end by compiling it in a TTY before going to bed, rather than in sway (my desktop environment) with all my programs open. It failed the first time but after closing more background processes I finally got it to work. 

I'm not really sure if this is an issue in of itself, but people might pop up in the future with these problems too?

I'll leave it up to you guys whether we close this or not - I'm okay now, but there could potentially be something to fix here if this package's building process is particularly egregious.
