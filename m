From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.cffi: use pytestCheckHook, move libffi to buildInputs
Date: Sat, 01 May 2021 18:30:44 +0000
Message-ID: <121401.c830675188@nixpkgs.nixlore.dev>
In-Reply-To: <121401@nixpkgs.nixlore.dev>
References: <121401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121401#issuecomment-830675188
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see any breaking changes.

Depending packages might inadvertently have used `libffi`.
