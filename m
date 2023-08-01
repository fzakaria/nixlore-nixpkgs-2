From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.txtai: init at 5.5.1
Date: Tue, 01 Aug 2023 11:59:50 +0000
Message-ID: <246489.rc1280522313@nixpkgs.nixlore.dev>
In-Reply-To: <246489.patch.2d692de75d3f@nixpkgs.nixlore.dev>
References: <246489@nixpkgs.nixlore.dev> <246489.patch.2d692de75d3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246489#discussion_r1280522313
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +, scikit-learn
> +, sentence-transformers
> +, croniter
> +, openpyxl
> +, requests
> +, xmltodict
> +# native check inputs
> +, unittestCheckHook

```suggestion
, faiss
, torch
, transformers
, huggingface-hub
, numpy
, pyyaml
, regex
, aiohttp
, fastapi
, uvicorn
, rich
, duckdb
, pillow
, networkx
, python-louvain
, onnx
, onnxruntime
, soundfile
, scipy
, ttstokenizer
, beautifulsoup4
, nltk
, pandas
, tika
, imagehash
, timm
, fasttext
, sentencepiece
, accelerate
, onnxmltools
, annoy
, hnswlib
, scikit-learn
, sentence-transformers
, croniter
, openpyxl
, requests
, xmltodict
, unittestCheckHook
```

This doesn't render that nice, but I suggested removing the comments and commented out packages.
