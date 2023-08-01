From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Tue, 01 Aug 2023 11:41:46 +0000
Message-ID: <245509.c1660143226@nixpkgs.nixlore.dev>
In-Reply-To: <245509@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#issuecomment-1660143226
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that it does not. `build` delegates to a build backend, which could depend on `wheel`, such as setuptools, or it could reimplement its own logic for creating wheels, such as flit-core.
