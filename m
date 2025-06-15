From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytestCheckHook: Switch from `python -m pytest` to simply `pytest`?
Date: Sun, 15 Jun 2025 20:55:26 +0000
Message-ID: <255262.c2974687648@nixpkgs.nixlore.dev>
In-Reply-To: <255262@nixpkgs.nixlore.dev>
References: <255262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255262#issuecomment-2974687648
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A cleaner way of injection could be appending to `PYTHONPATH` the path to the installed Python module inside `$out`.

Update: Here is the implementation:
- #417079
