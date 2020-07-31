From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.gast_0_2_2: init for tensorflow
Date: Fri, 31 Jul 2020 06:22:36 +0000
Message-ID: <89496.r458941444@nixpkgs.nixlore.dev>
In-Reply-To: <89496@nixpkgs.nixlore.dev>
References: <89496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89496#pullrequestreview-458941444
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

No this is not possible. We cannot have multiple versions of packages because this will cause runtime conflicts when mixing packages relying on the different versions.
