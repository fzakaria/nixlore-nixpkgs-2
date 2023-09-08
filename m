From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.natasha: init at 1.6.0
Date: Fri, 08 Sep 2023 04:20:55 +0000
Message-ID: <253417.rc1319336945@nixpkgs.nixlore.dev>
In-Reply-To: <253417.patch.b87ea3b156c3@nixpkgs.nixlore.dev>
References: <253417@nixpkgs.nixlore.dev> <253417.patch.b87ea3b156c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253417#discussion_r1319336945
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/natasha/default.nix b/pkgs/development/python-modules/natasha/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    ${python.interpreter} -m pytest tests
> +  '';
> +
> +  pythonImportCheck = [ "natasha" ];
> +
> +  meta = with lib; {
> +    description =
> +      "Natasha solves basic NLP tasks for Russian language: tokenization, sentence segmentation, word embedding, morphology tagging, lemmatization, phrase normalization, syntax parsing, NER tagging, fact extraction";

This sentence is a bit long for description, IMO.
How about citing `Solves basic Russian NLP tasks, API for lower level Natasha projects` from GitHub or `Named-entity recognition for russian language`?
https://github.com/natasha/natasha/blob/ebe33ff1be333af0059aa34da825dfd4abb15dc2/setup.py#L13
