From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: deprecate format and default to pyproject
Date: Sat, 09 May 2026 15:20:37 +0000
Message-ID: <253154.c4412853523@nixpkgs.nixlore.dev>
In-Reply-To: <253154@nixpkgs.nixlore.dev>
References: <253154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253154#issuecomment-4412853523
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What most people here don't understand is that `pyproject = true` is just setting `format = "pyproject"`.

If we keep `format` around then defaulting to `format = "pyproject"` would have been fine. We could have asserted for valid formats.
