From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-cadet-pinball: unstable-2021-12-02 -> 2.0.1
Date: Sat, 01 Jan 2022 00:27:54 +0000
Message-ID: <153013.c1003473723@nixpkgs.nixlore.dev>
In-Reply-To: <153013@nixpkgs.nixlore.dev>
References: <153013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153013#issuecomment-1003473723
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In release 2.0.1, the two lines in the cmakelists.txt file contained absolute paths. This was fixed in k4zmu2a/SpaceCadetPinball#115. Alternatively we could stay on release 2.0.1 and just patch the file using substituteInPlace. I am unsure which is preferred.

Generally in this case it would be better to point to release 2.0.1 and backport the patch fixing the issue. For example: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/accessibility/squeekboard/default.nix#L41-L48

We can get the patch here: https://patch-diff.githubusercontent.com/raw/k4zmu2a/SpaceCadetPinball/pull/115.patch
