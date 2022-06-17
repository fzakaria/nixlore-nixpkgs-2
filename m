From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/customization: propagate function arguments in callPackagesWith
Date: Fri, 17 Jun 2022 13:07:54 +0000
Message-ID: <177977.c1158853979@nixpkgs.nixlore.dev>
In-Reply-To: <177977@nixpkgs.nixlore.dev>
References: <177977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177977#issuecomment-1158853979
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implementation lgtm, but we should have a test for this, especially as we won't be exercising this feature through the expressions in Nixpkgs. You could add it to `lib/tests/misc.nix`.
