From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner impure environment
Date: Sat, 23 Apr 2022 04:09:07 +0000
Message-ID: <169812.c1107356137@nixpkgs.nixlore.dev>
In-Reply-To: <169812@nixpkgs.nixlore.dev>
References: <169812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169812#issuecomment-1107356137
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was unable to reproduce this with my system on 491ad20776074706da6befe0cb8334f2df23fc00.

Hopefully @veehaitch can comment on `makeWrapper` vs `patchelf`.  I am not sure if there is any history or context I am missing there; I do agree that it seems odd, and is likely the cause of the bug you are seeing.
