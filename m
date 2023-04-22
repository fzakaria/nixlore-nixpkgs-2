From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.django-haystack
Date: Sat, 22 Apr 2023 10:07:15 +0000
Message-ID: <227395.c1518586496@nixpkgs.nixlore.dev>
In-Reply-To: <227395@nixpkgs.nixlore.dev>
References: <227395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227395#issuecomment-1518586496
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bicected this to f228b9368b4c65775eb25dbb866fd5bba2ad3800

https://docs.python.org/release/3.10.10/whatsnew/changelog.html

has several mentions to `multiprocessing` module which is probably related to tests hanging at the end
