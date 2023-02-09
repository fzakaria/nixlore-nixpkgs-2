From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnn: 8.7.0
Date: Thu, 09 Feb 2023 20:25:50 +0000
Message-ID: <215226.c1424767358@nixpkgs.nixlore.dev>
In-Reply-To: <215226@nixpkgs.nixlore.dev>
References: <215226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215226#issuecomment-1424767358
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On that note, I recall someone in the chat asking for cudnn `8.2.*`. It's a dependency for `onnxruntime`. Maybe we should package that

- [onnxruntime using nvidia docker hub images](https://github.com/microsoft/onnxruntime/blob/23f0e442659c34010bd40aa59490b4e7933a8b3d/dockerfiles/Dockerfile.cuda#L8)
- [nvidia hub using cudnn 8.2.4](https://hub.docker.com/layers/nvidia/cuda/11.4.2-cudnn8-devel-ubuntu20.04/images/sha256-ee2393fbc1ed3ead15bd4f4225ef196949802070d3e184c85456bbf78b07b6e8?context=explore)
