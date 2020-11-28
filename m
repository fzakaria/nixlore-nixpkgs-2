From: "darkleaf" <darkleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [ruby] bundlerEnv does not respect propagatedBuildInputs
Date: Sat, 28 Nov 2020 14:29:12 +0000
Message-ID: <105079.c735237593@nixpkgs.nixlore.dev>
In-Reply-To: <105079@nixpkgs.nixlore.dev>
References: <105079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105079#issuecomment-735237593
X-GitHub-Login: darkleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't give any guarantee about the dependencies being available in the user env.

The `execjs` gem requires a JavaSritpt engine as a runtime dependency in the user env.
This is the only reason to add `propagatedBuildInputs` to the spec, is not it?

Or maybe this is a mistake?  Should the spec contain the `propagatedBuildInputs` key?
