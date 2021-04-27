From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spyder: fix build
Date: Tue, 27 Apr 2021 16:41:09 +0000
Message-ID: <120884.c827751092@nixpkgs.nixlore.dev>
In-Reply-To: <120884@nixpkgs.nixlore.dev>
References: <120884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120884#issuecomment-827751092
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

It looks like spyder has some custom dependency checks at runtime, I get a friendly GUI dialog with the following message.  But aside from this, spyder works now so let's merge this PR.

> You have missing dependencies!
>
> Mandatory:
> parso =0.7.0 : 0.8.1 (NOK)
>watchdog >=0.10.3;<2.0.0 : 2.0.3 (NOK)
>
> Please install them to avoid this message.
>
> Note: Spyder could work without some of these dependencies, however to have a smooth experience when using Spyder we strongly recommend you to install all the listed missing dependencies.
>
> Failing to install these dependencies might result in bugs. Please be sure that any found bugs are not the direct result of missing dependencies, prior to reporting a new issue.
