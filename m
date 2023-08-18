From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corrscope: remove setuptools dependency
Date: Fri, 18 Aug 2023 01:52:27 +0000
Message-ID: <249837.c1683218553@nixpkgs.nixlore.dev>
In-Reply-To: <249837@nixpkgs.nixlore.dev>
References: <249837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249837#issuecomment-1683218553
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! I am worried that this could be because ruamel.yaml switched to using [PEP 420](https://peps.python.org/pep-0420/) implicit namespace packages but ruamel.base did not. I saw this failure in a different application as well back when ruamel.yaml was updated. We will need to come up with a solution for this sort of thing as well.
