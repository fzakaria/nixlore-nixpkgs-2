From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciidoctor-with-extensions: enable html5s backend (#104831)
Date: Thu, 20 Jan 2022 14:58:23 +0000
Message-ID: <155265.r858366443@nixpkgs.nixlore.dev>
In-Reply-To: <155265@nixpkgs.nixlore.dev>
References: <155265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155265#pullrequestreview-858366443
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-review was successful and it seems functional, tested with:

```
~/.cache/nixpkgs-review/pr-155265/results/asciidoctor-with-extensions/bin/asciidoctor -r asciidoctor-html5s -b html5s example.adoc
```

Where `example.adoc` is this:

https://github.com/jirutka/asciidoctor-html5s/blob/master/test/examples/asciidoc-html/example.adoc

Reviewed-by: doronbehar <doronbehar@users.noreply.github.com>
