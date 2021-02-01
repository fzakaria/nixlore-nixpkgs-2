From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.xmlreader: Add internal dependency on `dom`
Date: Mon, 01 Feb 2021 13:12:18 +0000
Message-ID: <111317.r580336939@nixpkgs.nixlore.dev>
In-Reply-To: <111317@nixpkgs.nixlore.dev>
References: <111317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111317#pullrequestreview-580336939
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Using [this](https://stackoverflow.com/a/1835308) example and `php.withExtensions ({ all, enabled }: enabled ++ [ all.dom all.xmlreader ])` as the `php` package I was able to reproduce the error reported in https://github.com/NixOS/nixpkgs/issues/93647.

After applying this PR the error no longer exists.

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
