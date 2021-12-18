From: "krav" <krav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc: fix headphones mode; libspatialaudio: init at 0.3.0
Date: Sat, 18 Dec 2021 13:05:42 +0000
Message-ID: <150864.c997200032@nixpkgs.nixlore.dev>
In-Reply-To: <150864@nixpkgs.nixlore.dev>
References: <150864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150864#issuecomment-997200032
X-GitHub-Login: krav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are some trivial suggestions.

Thanks, I'll fix it.

> I successfully built `vlc` but not sure how to test it. I only have these modes in `Audio -> Stereo Mode`.

Seems that's what the menu looks like if you don't open material with surround sound. You should see all the available modes in Settings under `Audio -> Stereo audio output mode` after selecting showing `All` settings. [Here are some files to test with](https://www2.iis.fraunhofer.de/AAC/multichannel.html).
