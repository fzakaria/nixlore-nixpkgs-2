From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.unittestCheckHook: init
Date: Sun, 07 Aug 2022 09:42:34 +0000
Message-ID: <185430.c1207369290@nixpkgs.nixlore.dev>
In-Reply-To: <185430@nixpkgs.nixlore.dev>
References: <185430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185430#issuecomment-1207369290
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it is now, the unittest hook should be added to `checkInputs`, but after https://github.com/NixOS/nixpkgs/pull/185406 it needs to go to `nativeCheckInputs`.
