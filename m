From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.24.4 -> 0.25.0
Date: Tue, 24 May 2022 13:36:25 +0000
Message-ID: <170545.c1135933841@nixpkgs.nixlore.dev>
In-Reply-To: <170545@nixpkgs.nixlore.dev>
References: <170545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170545#issuecomment-1135933841
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the Darwin error, it is quite convoluted.  It's testing generating scripts to bootstrap the shell and it works locally, so it must be trying to use something in the environment, but the error message isn't telling us what.

I think it does try to download and install some kind of kitty stub in the test.  I think we should disable checks, or at least ignore that one.
