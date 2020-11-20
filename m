From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Breaking glibc changes cause crashes due to impurities
Date: Fri, 20 Nov 2020 10:26:55 +0000
Message-ID: <95808.c731084627@nixpkgs.nixlore.dev>
In-Reply-To: <95808@nixpkgs.nixlore.dev>
References: <95808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95808#issuecomment-731084627
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Almost all such problems I've seen around nixos.org apparently do come from `/run/opengl-driver`, so improving that would most likely be helpful to some people. We don't have many other library impurities, I think.

Two other common ones are:
 1. Input methods (recent glib bump broke input method support in applications linked to older glib version).
 2. Qt plugins such as themes (see recent flood of issues about KDE themes (built against 5.14) not working with Qt apps (built against 5.15).)

Neither of them cause segfaults though, AFAICT.
