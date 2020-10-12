From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 93: helm-3.3.1: 4 advisories [4.7]
Date: Mon, 12 Oct 2020 13:07:40 +0000
Message-ID: <99786.c707109163@nixpkgs.nixlore.dev>
In-Reply-To: <99786@nixpkgs.nixlore.dev>
References: <99786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99786#issuecomment-707109163
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Chili-Man I'm not aware of any. It usually boils down to: Retarget the update against release-20.09 and make it compile. Submit PR against release-20.09 or staging-20.09 if it would cause a large number of recompillations.
