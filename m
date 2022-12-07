From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many font derivations broken due to fetchzip interface change
Date: Wed, 07 Dec 2022 14:28:14 +0000
Message-ID: <204925.c1341047905@nixpkgs.nixlore.dev>
In-Reply-To: <204925@nixpkgs.nixlore.dev>
References: <204925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204925#issuecomment-1341047905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll do a sprint to convert them all to mkDerivation

Please use stdenvNoCC

Also while we are at it we should probably also do the other fonts in a second sprint.
