From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Sat, 23 Apr 2022 20:25:07 +0000
Message-ID: <169296.c1107643600@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1107643600
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> did you run nix-build --max-jobs 1?

Ran `nix-build . -A qt6Packages.qtbase --cores 1 --max-jobs 1` just now.

The C++ compilation parts behave well and stick to the specified amount of threads.

![Bildschirmfoto von 2022-04-23 22-12-59](https://user-images.githubusercontent.com/23431373/164944859-7597d95e-8617-4d81-87f9-c46642196bb0.png)

These "Generating" parts don't.

![Bildschirmfoto von 2022-04-23 22-20-26](https://user-images.githubusercontent.com/23431373/164944875-5014a60c-efed-4a5b-9782-50b14aeffaaf.png)
