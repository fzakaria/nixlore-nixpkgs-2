From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: deprecate format and default to pyproject
Date: Sat, 09 May 2026 15:33:17 +0000
Message-ID: <253154.c4412879904@nixpkgs.nixlore.dev>
In-Reply-To: <253154@nixpkgs.nixlore.dev>
References: <253154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253154#issuecomment-4412879904
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I wanted to introduce `pyproject = true` is to provide a path forward to change the default to pyproject. I don't think there would be a good way to change the default to `format = "pyproject"` without breaking out-of-tree packages silently. Adding a new `pyproject` option gives us time to deprecate things and show warnings before fulling removing them.

The only `format` option worth keeping other than `pyproject` is `wheel`, and I think the extra bit of complexity is worth it for a nicer transition to the pyproject default.
