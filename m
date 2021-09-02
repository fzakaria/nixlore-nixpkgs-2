From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's ctypes broken on macOS Big Sur
Date: Thu, 02 Sep 2021 23:07:05 +0000
Message-ID: <105038.c912119777@nixpkgs.nixlore.dev>
In-Reply-To: <105038@nixpkgs.nixlore.dev>
References: <105038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105038#issuecomment-912119777
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This got backported to Python 3.8 after all: https://github.com/python/cpython/pull/28054

The following releases contain the fix so far:

- Python 3.8.12: https://github.com/python/cpython/releases/tag/v3.8.12

- Python 3.9.7: https://github.com/python/cpython/releases/tag/v3.9.7
