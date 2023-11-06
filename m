From: "tr3foil" <tr3foil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doas ignores environment variables set up in PAM, leading to many issues on NixOS
Date: Mon, 06 Nov 2023 19:16:44 +0000
Message-ID: <158988.c1796082630@nixpkgs.nixlore.dev>
In-Reply-To: <158988@nixpkgs.nixlore.dev>
References: <158988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158988#issuecomment-1796082630
X-GitHub-Login: tr3foil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since we control what goes in /etc/pam/environment , we can also set them in /etc/doas.conf.
> It's an eyesore and can cannot handle variable interpolation like PAM, but here's my workaround:

Is there a reason not to upstream this workaround into the `doas` module?
