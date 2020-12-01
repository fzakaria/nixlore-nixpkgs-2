From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php80: init at 8.0.0
Date: Tue, 01 Dec 2020 12:07:41 +0000
Message-ID: <104159.r541832422@nixpkgs.nixlore.dev>
In-Reply-To: <104159@nixpkgs.nixlore.dev>
References: <104159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104159#pullrequestreview-541832422
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'd say that this is good to go for now.

We don't break eval. We have a building package with all default extensions that existed since before in the default install.

We can always touch up things later when it's easier to test with binary caches etc.

Marking packages that doesn't build as broken is a common practice before next release if we don't get to it before then.

Reviewed-by: etu <etu@users.noreply.github.com>
