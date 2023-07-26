From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python flask module crashing when passed the --debug flag
Date: Wed, 26 Jul 2023 09:42:46 +0000
Message-ID: <245450.c1651387157@nixpkgs.nixlore.dev>
In-Reply-To: <245450@nixpkgs.nixlore.dev>
References: <245450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245450#issuecomment-1651387157
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is a picture of me running it and flask crashing.

I think flask tries to import the wrapper script instead of python script. Somewhere in the flask code there is an import statement which we need to patch to fix that.
