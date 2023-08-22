From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: UI controls in the "preferences" pages are broken
Date: Tue, 22 Aug 2023 16:28:42 +0000
Message-ID: <248357.c1688544321@nixpkgs.nixlore.dev>
In-Reply-To: <248357@nixpkgs.nixlore.dev>
References: <248357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248357#issuecomment-1688544321
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found an even better workaround than using qt5 for this (fyi @mohe2015, since you originally reported this).

On my machine, if I go to:

Tools -> Preferences -> Appearance (tab) -> User Interface (section) -> Style

and select the 'Style' as 'Native' instead of 'Anki' in the dropdown, then all the other preference controls also start to work.

It looks like this bug impacts the 'Anki' style, which is the default.

Changing to the 'Native' style seems like an okay workaround for now since the style doesn't even influence that much of anki.
