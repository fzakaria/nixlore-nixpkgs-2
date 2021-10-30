From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swaylock isn't added to `/etc/pam.d` by default
Date: Sat, 30 Oct 2021 11:29:19 +0000
Message-ID: <143365.c955194368@nixpkgs.nixlore.dev>
In-Reply-To: <143365@nixpkgs.nixlore.dev>
References: <143365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143365#issuecomment-955194368
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modules have the advantage that they isolate the implementation, e.g if the pam thing will work differently in the future we could just change it there. Still probably not worth in in this case and fixing the module evaluation slowdown is probably not happening soon.
