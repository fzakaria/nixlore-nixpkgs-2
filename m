From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portaudio: remove Werror
Date: Sat, 28 Aug 2021 22:42:37 +0000
Message-ID: <136060.c907698727@nixpkgs.nixlore.dev>
In-Reply-To: <136060@nixpkgs.nixlore.dev>
References: <136060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136060#issuecomment-907698727
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Werror is just too strict, it's handy for dev work but it's annoying for downstreams that just want to use the package without having to deal with fallout on every compiler upgrade. Why keep doing extra work that doesn't bring any value (IMO)?

I think it's an unneccessary burden to disable specific warnings every time a compiler upgrade happens. The package was working in the past, why should it be broken on a compiler upgrade?
