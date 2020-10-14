From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-desktopitem: refactoring, documentation and improvement
Date: Wed, 14 Oct 2020 21:14:04 +0000
Message-ID: <91790.c708663640@nixpkgs.nixlore.dev>
In-Reply-To: <91790@nixpkgs.nixlore.dev>
References: <91790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91790#issuecomment-708663640
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Wait, now that I think about it: With the true instead of "true" change we might actually be introducing type errors. We need to find them and fix them in affected packages.
> 
> But why should it? We only only change the type of the default value, but the value itself still can be of _any_ type.

~~It should actually break on all packages, that have specified that option before, because they have all supplied a string, but we now expect a boolean.~~ I didn‘t actually read your code. Apparently you have thought of that. Thanks.

(Fun fact: I have learned since yesterday, that is not specified with what terminal to open a desktop file and finding a standard for that is an at least 10 year old issue in gnome with a lot of bikeshedding on xdg lists…)
