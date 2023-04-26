From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frei0r: 1.7.0 -> 1.8.0, and fix/add cudaSupport
Date: Wed, 26 Apr 2023 19:37:58 +0000
Message-ID: <226666.r1402682105@nixpkgs.nixlore.dev>
In-Reply-To: <226666@nixpkgs.nixlore.dev>
References: <226666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226666#pullrequestreview-1402682105
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

CUDA part looks good

EDIT: `cuda_nvcc` belongs in `nativeBuildInputs`, but there's a chance it won't work without another `cuda_nvcc` in `buildInputs`, so the current version is good enough

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
