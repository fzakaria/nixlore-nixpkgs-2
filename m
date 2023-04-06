From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: llama.cpp
Date: Thu, 06 Apr 2023 01:52:02 +0000
Message-ID: <224921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224921
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[llama.cpp](https://github.com/ggerganov/llama.cpp) is a popular harness for LLaMA-derived large language models.

I'll probably make a bit of work towards getting this packaged, but I bet that somebody else has already gotten started. I'm just making the issue for visibility.

I would recommend that folks work on several distinct pieces, rather than trying to do this all in one go:

* Package the main `llama.cpp` C++ binaries
* Add in the extra `llama.cpp` Python scripts
* Write a shell script which does the model conversion routines listed in the `llama.cpp` readme
* Ask a neighbor to get the hashes for the models, so that we can add fixed-output derivation hashes to nixpkgs

I can do this final step, or any neighbor which uses e.g. [magnetico](https://boramalper.org/labs/magnetico/) can search for "llama" to find the magnet links and compute the hashes.

**Metadata**

* homepage URL: https://github.com/ggerganov/llama.cpp
* source URL: https://github.com/ggerganov/llama.cpp
* license: MIT
* platforms: Linux, Darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224921
