From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: 1.15.1 -> 1.16.3
Date: Sat, 20 Jan 2024 00:34:04 +0000
Message-ID: <258392.c1901435539@nixpkgs.nixlore.dev>
In-Reply-To: <258392@nixpkgs.nixlore.dev>
References: <258392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258392#issuecomment-1901435539
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/kzdxv2ns7qq1dsbr30wj4n9yq2j8j699-python3.11-fastembed-0.1.2.drv' failed with exit code 1;
       last 10 log lines:
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built fastembed-0.1.1-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for fastembed-0.1.1-py3-none-any.whl
       >   - huggingface-hub not installed
       >   - onnx not installed
       For full logs, run 'nix log /nix/store/kzdxv2ns7qq1dsbr30wj4n9yq2j8j699-python3.11-fastembed-0.1.2.drv'.
error: builder for '/nix/store/dqpzmjmmd4pwd9d6kqwsjjxgylgsmwch-python3.11-tf2onnx-1.15.1.drv' failed with exit code 1;
       last 10 log lines:
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Found duplicated packages in closure for dependency 'protobuf':
       >        protobuf 4.24.4 (/nix/store/gknbg49nip7j60a53ch5g1b0hbxvqrhi-python3.11-protobuf-4.24.4/lib/python3.11/site-packages/protobuf-4.24.4.dist-info)
       >        protobuf 4.21.12 (/nix/store/fpcpf3fs5dbn0g3inkm2gl1zxk13d123-python3.11-protobuf-4.21.12/lib/python3.11/site-packages/protobuf-4.21.12.dist-info)
       >
       > Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
       For full logs, run 'nix log /nix/store/dqpzmjmmd4pwd9d6kqwsjjxgylgsmwch-python3.11-tf2onnx-1.15.1.drv'.
```



These are all unrelated to this PR I'd say
