From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.spacy_models: 2.3.0 -> 3.0.0
Date: Mon, 17 May 2021 20:46:08 +0000
Message-ID: <123208.c842626884@nixpkgs.nixlore.dev>
In-Reply-To: <123208@nixpkgs.nixlore.dev>
References: <123208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123208#issuecomment-842626884
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`spacy-alignments` fails to build for me on macos 10.15:

```
ld: library not found for -liconv
```

Adding `buildInputs = [ libiconv ]` for darwin fixes it.
