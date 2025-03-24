From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python `optional-dependencies` build-time support
Date: Mon, 24 Mar 2025 23:09:58 +0000
Message-ID: <202948.c2749597100@nixpkgs.nixlore.dev>
In-Reply-To: <202948@nixpkgs.nixlore.dev>
References: <202948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202948#issuecomment-2749597100
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`extras_requires` is still referenced in the documentation for `optional-dependencies`, but it's gone from Nixpkgs + the rest of the manual.

I have a `pyproject.toml` that lists development dependencies in an `optional-dependencies` list, and it's not clear how to build them into a `mkPythonEditablePackage`.
