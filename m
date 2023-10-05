From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: granted wrapper script throws return error
Date: Thu, 05 Oct 2023 18:25:42 +0000
Message-ID: <258867.c1749431017@nixpkgs.nixlore.dev>
In-Reply-To: <258867@nixpkgs.nixlore.dev>
References: <258867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258867#issuecomment-1749431017
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn, their shell scripts and packaging are awful, I've switched over to aws-sso-cli.

Briefly checking, should not this be an upstream issue?

--

I've installed v0.17.1 unstable version and `assume -c` runs fine, opening a dedicated container tab in Firefox, no issues observed.

Have you tried running it not under WSL?
