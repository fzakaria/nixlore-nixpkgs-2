From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add/fix darwin support for various virt-manager dependencies
Date: Thu, 31 Mar 2022 08:04:36 +0000
Message-ID: <152348.c1084236399@nixpkgs.nixlore.dev>
In-Reply-To: <152348@nixpkgs.nixlore.dev>
References: <152348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152348#issuecomment-1084236399
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`asgiref` is not passing tests on Mac OS. I have created https://github.com/django/asgiref/pull/321 and confirmed that it builds and tests pass now.

Depending on upstream, we can wait until `3.5.1` is tagged and released, or we can carry a patch for `asgiref` until that happens. @SuperSandro2000, given you are the maintainer of `asgiref`, thoughts?
