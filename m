From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Sat, 01 May 2021 05:42:55 +0000
Message-ID: <111487.c830551483@nixpkgs.nixlore.dev>
In-Reply-To: <111487@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#issuecomment-830551483
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These may not be related to these particular changes, but I did a full `nixpkgs-review` of #121335 and there were a few llvm related failures

```
builder for '/nix/store/nv1f71l2sx1zkkzfgvysi5mcicms43fw-halide-10.0.0.drv' failed with exit code 1; last 10 log lines:

    Add the installation prefix of "LLVM" to CMAKE_PREFIX_PATH or set
    "LLVM_DIR" to a directory containing one of the above files.  If "LLVM"
    provides a separate development package or SDK, be sure it has been
    installed.


  -- Configuring incomplete, errors occurred!
  See also "/build/source/build/CMakeFiles/CMakeOutput.log".
  See also "/build/source/build/CMakeFiles/CMakeError.log".
  ```
  hmm, thought there was going to be more when writing the post, just looks like one :)
