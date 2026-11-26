From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create services.mlflow
Date: Thu, 26 Nov 2026 01:06:33 +0000
Message-ID: <181484.c7179440258@nixpkgs.nixlore.dev>
In-Reply-To: <181484@nixpkgs.nixlore.dev>
References: <181484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181484#issuecomment-7179440258
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove `lib.mdDoc` on rebase; option-doc evaluation fails because the helper was removed.
- Drop the `PYTHONPATH` wrapper addition; master's `subprocess-pythonpath.patch` covers subprocess imports.
- With those changes, the VM check passes on master: service startup, HTTP 200, and experiment creation/retrieval.
