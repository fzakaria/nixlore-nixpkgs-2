From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing Manual text is awkward
Date: Tue, 07 Feb 2023 03:45:03 +0000
Message-ID: <214989.c1420156545@nixpkgs.nixlore.dev>
In-Reply-To: <214989@nixpkgs.nixlore.dev>
References: <214989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214989#issuecomment-1420156545
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we're working on it together with other nixos-render-docs work. expect the xml part of the workflow to disappear before too long :)

> I propose the CI builds the relevant xml, instead of the developers.

that would require running `md-to-db.sh` as part of the manual build, which hugely inflates the manual closure size. (coincidentally also the reason that's not how things work today)
