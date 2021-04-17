From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: put the different ansible versions in the python-packages set.
Date: Sat, 17 Apr 2021 07:12:47 +0000
Message-ID: <119609.c821780417@nixpkgs.nixlore.dev>
In-Reply-To: <119609@nixpkgs.nixlore.dev>
References: <119609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119609#issuecomment-821780417
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes and no. Applications are typically outside of the package set. One reason for this is because they should have the possibility to have different dependencies. With Python libraries that is not possible at all, or we would end up with an inconsistent set resulting in collisions.

Do you need to be able to import ansible modules?
