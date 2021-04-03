From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyxt: 2020-10-23 -> 2021-03-27
Date: Sat, 03 Apr 2021 09:16:05 +0000
Message-ID: <117902.c812838868@nixpkgs.nixlore.dev>
In-Reply-To: <117902@nixpkgs.nixlore.dev>
References: <117902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117902#issuecomment-812838868
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I would expect that was the top-level nyxt running, what's the difference though?

The top-level application Nyxt is wrapped with all the GTK environment setup; lispPackages part is not.

>As for the font issue, that happened already on the nyxt help page (M-x help), which worked fine on the nyxt guix pack I downloaded before.

Works for me. Also, isn't it C-space help instead of M-x help?

Have you tried it under a freshly-created empty user account?

(My testing was in a pretty restricted jail with empty but writeable $HOME)
