From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.huggingface-hub: 0.15.1 -> 0.16.4
Date: Fri, 08 Sep 2023 02:16:39 +0000
Message-ID: <253881.c1710982814@nixpkgs.nixlore.dev>
In-Reply-To: <253881@nixpkgs.nixlore.dev>
References: <253881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253881#issuecomment-1710982814
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 253881` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  66 packages marked as broken and skipped:

- khoj
- khoj.dist
- libretranslate
- libretranslate.dist
- pentestgpt
- pentestgpt.dist
- python310Packages.argos-translate-files
- python310Packages.argos-translate-files.dist
- python310Packages.argostranslate
- python310Packages.argostranslate.dist
- python310Packages.cleanlab
- python310Packages.cleanlab.dist
- python310Packages.ctranslate2
- python310Packages.ctranslate2.dist
- python310Packages.faster-whisper
- python310Packages.faster-whisper.dist
- python310Packages.gradio
- python310Packages.gradio.dist
- python310Packages.k-diffusion
- python310Packages.k-diffusion.dist
- python310Packages.langchain
- python310Packages.langchain.dist
- python310Packages.libretranslate
- python310Packages.libretranslate.dist
- python310Packages.openllm
- python310Packages.openllm.dist
- python310Packages.shap
- python310Packages.shap.dist
- python310Packages.spacy-transformers
- python310Packages.spacy-transformers.dist
- python310Packages.speechbrain
- python310Packages.speechbrain.dist
- python310Packages.translatehtml
- python310Packages.translatehtml.dist
- python310Packages.unstructured-inference
- python310Packages.unstructured-inference.dist
- python311Packages.argos-translate-files
- python311Packages.argos-translate-files.dist
- python311Packages.argostranslate
- python311Packages.argostranslate.dist
- python311Packages.cleanlab
- python311Packages.cleanlab.dist
- python311Packages.ctranslate2
- python311Packages.ctranslate2.dist
- python311Packages.faster-whisper
- python311Packages.faster-whisper.dist
- python311Packages.gradio
- python311Packages.gradio.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.libretranslate
- python311Packages.libretranslate.dist
- python311Packages.openllm
- python311Packages.openllm.dist
- python311Packages.spacy-transformers
- python311Packages.spacy-transformers.dist
- python311Packages.speechbrain
- python311Packages.speechbrain.dist
- python311Packages.translatehtml
- python311Packages.translatehtml.dist
- tts
- tts.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

  2 packages failed to build:

- openai-whisper (python310Packages.openai-whisper)
- openai-whisper.dist (python310Packages.openai-whisper.dist)

  62 packages built:

- python310Packages.accelerate
- python310Packages.accelerate.dist
- python310Packages.anthropic
- python310Packages.anthropic.dist
- python310Packages.datasets
- python310Packages.datasets.dist
- python310Packages.effdet
- python310Packages.effdet.dist
- python310Packages.evaluate
- python310Packages.evaluate.dist
- python310Packages.huggingface-hub
- python310Packages.huggingface-hub.dist
- python310Packages.manifest-ml
- python310Packages.manifest-ml.dist
- python310Packages.minichain
- python310Packages.minichain.dist
- python310Packages.optimum
- python310Packages.optimum.dist
- python310Packages.peft
- python310Packages.peft.dist
- python310Packages.sentence-transformers
- python310Packages.sentence-transformers.dist
- python310Packages.stanza
- python310Packages.stanza.dist
- python310Packages.timm
- python310Packages.timm.dist
- python310Packages.tokenizers
- python310Packages.tokenizers.dist
- python310Packages.transformers
- python310Packages.transformers.dist
- python310Packages.txtai
- python310Packages.txtai.dist
- python311Packages.accelerate
- python311Packages.accelerate.dist
- python311Packages.anthropic
- python311Packages.anthropic.dist
- python311Packages.datasets
- python311Packages.datasets.dist
- python311Packages.effdet
- python311Packages.effdet.dist
- python311Packages.evaluate
- python311Packages.evaluate.dist
- python311Packages.huggingface-hub
- python311Packages.huggingface-hub.dist
- python311Packages.manifest-ml
- python311Packages.manifest-ml.dist
- python311Packages.optimum
- python311Packages.optimum.dist
- python311Packages.peft
- python311Packages.peft.dist
- python311Packages.sentence-transformers
- python311Packages.sentence-transformers.dist
- python311Packages.stanza
- python311Packages.stanza.dist
- python311Packages.timm
- python311Packages.timm.dist
- python311Packages.tokenizers
- python311Packages.tokenizers.dist
- python311Packages.transformers
- python311Packages.transformers.dist
- python311Packages.txtai
- python311Packages.txtai.dist

python310Packages.openai-whisper is already broken on master
```
tests/test_timing.py .......Fatal Python error: Segmentation fault
```
