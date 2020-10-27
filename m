From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig 2.13 without recent patches makes parts of Emacs unusable
Date: Tue, 27 Oct 2020 07:46:49 +0000
Message-ID: <101813.c717054108@nixpkgs.nixlore.dev>
In-Reply-To: <101813@nixpkgs.nixlore.dev>
References: <101813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101813#issuecomment-717054108
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the issue is from the last unstable release to now is 79 commits https://gitlab.freedesktop.org/fontconfig/fontconfig/-/compare/2.13.92...master, I assume you only mean the patches by Matthias Clasen in that range fix the issue?
I almost feel... like we should use fontconfig master on unstable. We should however have those patches from Matthias Clasen and  ~others?~ as well for memory leaks on stable. cc @jtojnar
