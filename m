From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-fhs-userenv-bubblewrap: disable unshare* by default, add optional extra command to run before start
Date: Tue, 01 Nov 2022 02:32:40 +0000
Message-ID: <198869.c1297939251@nixpkgs.nixlore.dev>
In-Reply-To: <198869@nixpkgs.nixlore.dev>
References: <198869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198869#issuecomment-1297939251
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#195126 - from discussion in those comments it looks like the default unshare should be false.

cc @jonringer @imsofi how does this look?

I think if this is fine we don't want to merge it until after 22.11 is cut in case there are any breaking changes, so marked as draft.

I still need to make a cleanup commit removing anything explicitly setting these false which is now redundant.
