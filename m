From: "onepersonintheuniverse" <onepersonintheuniverse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gephi can't initialize graph window
Date: Sat, 14 Mar 2026 07:47:57 +0000
Message-ID: <202025.c4059949774@nixpkgs.nixlore.dev>
In-Reply-To: <202025@nixpkgs.nixlore.dev>
References: <202025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202025#issuecomment-4059949774
X-GitHub-Login: onepersonintheuniverse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me `steam-run`, `nixGL`, and the declarative fix all "work" until I scale the panes in the application, at which point it goes haywire and starts to render a ghost trail of the panes and switching from Overview to Data Laboratory and back makes the Graph pane non-functional and gray until next time I open the program. Directly downloading from the Gephi website and using `steam-run` on the provided shell script works best, although some panes flicker on resize.
