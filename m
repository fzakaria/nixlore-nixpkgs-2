From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gollum: add additional dependencies
Date: Wed, 04 Aug 2021 21:21:09 +0000
Message-ID: <130683.r722749789@nixpkgs.nixlore.dev>
In-Reply-To: <130683@nixpkgs.nixlore.dev>
References: <130683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130683#pullrequestreview-722749789
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Finally found time to test this on my gollum installation. Everything works but ReStructured text, which is due to gollum still demanding Python 2. This should change when we bump gollum to the latest version where this patch is included: https://github.com/gollum/gollum-lib/pull/401

Thanks!

Reviewed-by: erictapen <erictapen@users.noreply.github.com>
