From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPypi: fix computeWheelUrl
Date: Thu, 30 Mar 2023 10:49:40 +0000
Message-ID: <223897.c1490089624@nixpkgs.nixlore.dev>
In-Reply-To: <223897@nixpkgs.nixlore.dev>
References: <223897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223897#issuecomment-1490089624
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change does not hold for all pypi packages, which is why we need to keep the manual way intact, which is setting an explicit pname inside `fetchPypi`.

A few examples:
- https://pypi.org/project/mbed-cli/#files
- https://pypi.org/project/agda-pkg/#files
- https://pypi.org/project/eliot-tree/#files
