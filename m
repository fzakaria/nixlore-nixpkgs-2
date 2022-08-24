From: "iopq" <iopq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $HTTP_PROXY is not set when setting a proxy
Date: Wed, 24 Aug 2022 19:00:29 +0000
Message-ID: <188132.c1226117276@nixpkgs.nixlore.dev>
In-Reply-To: <188132@nixpkgs.nixlore.dev>
References: <188132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188132#issuecomment-1226117276
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this be fixed at our side or maybe at the Wine side? I wonder how much other software requires uppercase for this environment variable.

Actually, I just noticed they use both variables, but some software sometimes ignores proxies, so it might not be a Wine issue after all

https://unix.stackexchange.com/questions/212894/whats-the-right-format-for-the-http-proxy-environment-variable-caps-or-no-ca

https://about.gitlab.com/blog/2021/01/27/we-need-to-talk-no-proxy/

Maybe it's not worth changing after all
