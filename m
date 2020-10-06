From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible: 2.10.0 -> 2.10.2
Date: Tue, 06 Oct 2020 08:21:57 +0000
Message-ID: <99701.c704112471@nixpkgs.nixlore.dev>
In-Reply-To: <99701@nixpkgs.nixlore.dev>
References: <99701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99701#issuecomment-704112471
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I messed up. This is the ansible-base package, not ansible itself.

Ansible 2.10 is up on PyPi though https://pypi.org/project/ansible/. We need to package `ansible-base` (https://pypi.org/project/ansible-base/) as well.
