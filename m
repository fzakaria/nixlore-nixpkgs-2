From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide NSS modules globally, make nscd unnecessary
Date: Wed, 22 Sep 2021 09:00:26 +0000
Message-ID: <138178.c924727288@nixpkgs.nixlore.dev>
In-Reply-To: <138178@nixpkgs.nixlore.dev>
References: <138178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138178#issuecomment-924727288
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erikarvstedt @r-burns I incorporated your suggestions, rebuilt, and re-run the `avahi` and `google-oslogin` tests. I also realized we can drop a bunch of `LD_LIBRARY_PATH` environment variables.
