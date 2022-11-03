From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: wrong node directory
Date: Thu, 03 Nov 2022 18:02:36 +0000
Message-ID: <189104.c1302483987@nixpkgs.nixlore.dev>
In-Reply-To: <189104@nixpkgs.nixlore.dev>
References: <189104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189104#issuecomment-1302483987
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure  you use version 3 or newer of the checkout (and other node based tools) https://github.com/actions/checkout.

For me upgrading to version 3 solved it.
