From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-tty: skip build qt5 and gtk2 libraries
Date: Wed, 04 Nov 2020 08:40:11 +0000
Message-ID: <96306.c721592694@nixpkgs.nixlore.dev>
In-Reply-To: <96306@nixpkgs.nixlore.dev>
References: <96306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96306#issuecomment-721592694
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, to reply to the issue description: No, there's currently no way to skip building these, and I don't think it'll be beneficial - I'd suggest bulding gnupg without pinentry support for these usecases, which already is supported.
