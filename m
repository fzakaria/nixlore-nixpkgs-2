From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.orgPackages: deprecated
Date: Thu, 02 Dec 2021 17:25:01 +0000
Message-ID: <148236.c984838481@nixpkgs.nixlore.dev>
In-Reply-To: <148236@nixpkgs.nixlore.dev>
References: <148236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148236#issuecomment-984838481
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@collares I think you are right about that, let's backport. It's not like we are breaking any attribute names except for anyone who explicitly used `orgPackages` (and even in that case we could have a dummy `orgPackages` set on the release branch).
