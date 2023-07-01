From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtklock package does not set up PAM config, making it impossible to unlock the screen
Date: Sat, 01 Jul 2023 10:24:54 +0000
Message-ID: <240886.c1615835815@nixpkgs.nixlore.dev>
In-Reply-To: <240886@nixpkgs.nixlore.dev>
References: <240886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240886#issuecomment-1615835815
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the best solution would be to create a module (like suggested in the expected behavior).
The module would also add the required PAM settings if enabled. That's also how other programs do that, if additional setup is neeeded
