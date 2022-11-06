From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emanote: init at 0.8.0.0
Date: Sun, 06 Nov 2022 14:35:19 +0000
Message-ID: <199442.c1304815457@nixpkgs.nixlore.dev>
In-Reply-To: <199442@nixpkgs.nixlore.dev>
References: <199442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199442#issuecomment-1304815457
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, this is what I did for neuron:

```
          remove-references-to -t ${self.pandoc-types} $out/bin/neuron
          remove-references-to -t ${self.warp} $out/bin/neuron
          remove-references-to -t ${self.HTTP} $out/bin/neuron
          remove-references-to -t ${self.js-jquery} $out/bin/neuron
          remove-references-to -t ${self.js-dgtable} $out/bin/neuron
          remove-references-to -t ${self.js-flot} $out/bin/neuron
```
