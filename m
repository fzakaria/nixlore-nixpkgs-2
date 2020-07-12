From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sentencepiece: 0.1.91 -> 0.1.92
Date: Sun, 12 Jul 2020 05:25:22 +0000
Message-ID: <89791.c657177216@nixpkgs.nixlore.dev>
In-Reply-To: <89791@nixpkgs.nixlore.dev>
References: <89791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89791#issuecomment-657177216
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing, as sentencepiece 0.1.92 seems to cause segmentations faults in transformers: 

https://github.com/huggingface/transformers/pull/5418
https://github.com/google/sentencepiece/issues/505
