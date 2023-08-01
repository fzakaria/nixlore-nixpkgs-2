From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Tue, 01 Aug 2023 10:24:59 +0000
Message-ID: <245509.c1660027155@nixpkgs.nixlore.dev>
In-Reply-To: <245509@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#issuecomment-1660027155
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we really need to explicitly add `wheel` everywhere? Maybe setuptools and friends should just propagate it.
