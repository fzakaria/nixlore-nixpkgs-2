From: "Magnie" <Magnie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ModuleNotFoundError when running semanage from selinux-python
Date: Fri, 08 Nov 2024 02:30:48 +0000
Message-ID: <252620.c2463634593@nixpkgs.nixlore.dev>
In-Reply-To: <252620@nixpkgs.nixlore.dev>
References: <252620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252620#issuecomment-2463634593
X-GitHub-Login: Magnie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found this while trying to solve an issue with the same error message because it was failing my Ansible scripts. Installing `python3-libsemanage` worked for me on AlmaLinux 9. It looks like `libsemanage` is available for [NixOS](https://search.nixos.org/packages?channel=24.05&show=libsemanage&from=0&size=50&sort=relevance&type=packages&query=libsemanage) and it says one of the outputs is `py`? Maybe that'll work?
