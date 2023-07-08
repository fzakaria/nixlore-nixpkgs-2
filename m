From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.setupCudaHook: init
Date: Sat, 08 Jul 2023 18:43:28 +0000
Message-ID: <233581.c1627456949@nixpkgs.nixlore.dev>
In-Reply-To: <233581@nixpkgs.nixlore.dev>
References: <233581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233581#issuecomment-1627456949
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FindCUDAToolkit.cmake module doesn't handle redistributables

- It's expected to: https://gitlab.kitware.com/cmake/cmake/-/issues/24663
- Also, I don't know if this is helpful, but afaiu cuda language support and cudatoolkit libraries support are different things: https://gitlab.kitware.com/cmake/cmake/-/issues/24915.

But it seems like cuda libraries as transitive dependencies are an issue, maybe this is something we should report?
