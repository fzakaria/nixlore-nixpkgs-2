From: "toschmidt" <toschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undocumented: Mailspring requires `gnome-keyring.enable = true;`
Date: Wed, 04 Nov 2020 16:48:56 +0000
Message-ID: <102637.c721846845@nixpkgs.nixlore.dev>
In-Reply-To: <102637@nixpkgs.nixlore.dev>
References: <102637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102637#issuecomment-721846845
X-GitHub-Login: toschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gnome-keyring must be enabled to run Mailspring:
> If you are getting this error on Linux, and aren't on a guest account, it's likely that you don't have the proper keyring installed. Install gnome-keyring and/or libsecret from your package manager and try running Mailspring again.

You have to install both packages, as the error message also suggests.
