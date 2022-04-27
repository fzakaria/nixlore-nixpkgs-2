From: "OliverEvans96" <OliverEvans96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nyxt-2.2.3: ERROR **: 00:27:46.959: Unable to configure xdg-desktop-portal access in the WebKit sandbox: GApplication is required.
Date: Wed, 27 Apr 2022 23:55:25 +0000
Message-ID: <158005.c1111587725@nixpkgs.nixlore.dev>
In-Reply-To: <158005@nixpkgs.nixlore.dev>
References: <158005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158005#issuecomment-1111587725
X-GitHub-Login: OliverEvans96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that building from source on `master` via `make` on NixOS works without disabling sandboxing, but installing from nixpkgs produces this issue.
