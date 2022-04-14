From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_5: 5.0.0 -> 5.1.1
Date: Thu, 14 Apr 2022 19:50:16 +0000
Message-ID: <168476.c1099568095@nixpkgs.nixlore.dev>
In-Reply-To: <168476@nixpkgs.nixlore.dev>
References: <168476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168476#issuecomment-1099568095
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke tensorflow-datasets, jax, jaxlib, jaxlibWithCuda, augmax, flax, dm-haiku, treeo, treex, elegy, optax, and likely many others. See https://github.com/NixOS/nixpkgs/issues/168568 for example. Please run nixpkgs-review before merging in the future.

Please fix these issues, or revert this change. If I don't hear back, I'll go ahead and revert tomorrow.
