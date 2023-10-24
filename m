From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update/fix several python packages
Date: Tue, 24 Oct 2023 10:27:24 +0000
Message-ID: <250349.c1776940269@nixpkgs.nixlore.dev>
In-Reply-To: <250349@nixpkgs.nixlore.dev>
References: <250349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250349#issuecomment-1776940269
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting some failures buidling the transformers package on latest master
```
applying patch /nix/store/j48r8v51cx70a9g5alj91lss45w9qydg-remove-jnp-device-array.patch
patching file src/transformers/models/bart/modeling_flax_bart.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
...skipping...
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/transformers/models/vision_encode>
patching file src/transformers/models/whisper/modeling_flax_whisper.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/transformers/models/whisper/model>
patching file src/transformers/models/xglm/modeling_flax_xglm.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/transformers/models/xglm/modeling>
patching file src/transformers/models/xlm_roberta/modeling_flax_xlm_roberta.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/transformers/models/xlm_roberta/m>
patching file templates/adding_a_new_model/cookiecutter-template-{{cookiecutter.modelna>
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
```

Maybe it's just a matter of rebasing ?
