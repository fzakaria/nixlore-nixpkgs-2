From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add support for conda binary packages
Date: Mon, 17 May 2021 06:44:04 +0000
Message-ID: <123323.c842048317@nixpkgs.nixlore.dev>
In-Reply-To: <123323@nixpkgs.nixlore.dev>
References: <123323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123323#issuecomment-842048317
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is my intention to get rid of the `format = ...` in time. Instead, users should select the hooks they need based on the build system of the package. Therefore, I think here the changes to `buildPythonPackage` should be undone. Instead, if you want to work with conda, add those hooks to `nativeBuildInputs`.

We also need to agree on who will maintain additions like these in Nixpkgs.
