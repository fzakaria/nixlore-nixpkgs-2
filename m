From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Fri, 06 Jan 2023 11:30:05 +0000
Message-ID: <201859.c1373498623@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1373498623
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > As I wrote on the PR, in my opinion replacing "abandoned" software with a binary blob is not an improvement.
> 
> We use the prebuilt binaries for bootstrapping. This is nothing really new, for example we do the same with OpenJDK.

Yes, but there is a desire in Nixpkgs to minimize the bootstrapping seed, for exactly the same reason: security. And that is not only for the stdenv but really anywhere. The fact that we do this elsewhere does not make it less desirable.
