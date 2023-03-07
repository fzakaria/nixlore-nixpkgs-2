From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pianotrans: Use torch-bin on darwin
Date: Tue, 07 Mar 2023 17:24:49 +0000
Message-ID: <219104.c1458553098@nixpkgs.nixlore.dev>
In-Reply-To: <219104@nixpkgs.nixlore.dev>
References: <219104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219104#issuecomment-1458553098
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think https://github.com/NixOS/nixpkgs/pull/220017 fixes the problem, with the patch I got:

```
Queue: /Users/azuwis/src/pianotrans/test/cut_liszt.opus
--------------------------------------------------------------------------------
Checkpoint path: /nix/store/c4l57n8cql9pa5ngaf6kal428wsi4qdq-python3.10-piano-transcription-inference-0.0.5/share/checkpoint.pth
Using cpu for inference.
Using CPU.
--------------------------------------------------------------------------------
Transcribe: /Users/azuwis/src/pianotrans/test/cut_liszt.opus
Segment 0 / 3
Segment 1 / 3
Segment 2 / 3
Segment 3 / 3
Write out to /Users/azuwis/src/pianotrans/test/cut_liszt.opus.mid
Transcribe time: 9.012 s
--------------------------------------------------------------------------------
Queue finished.
--------------------------------------------------------------------------------
```
