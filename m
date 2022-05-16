From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add git-jump to PATH
Date: Mon, 16 May 2022 21:26:57 +0000
Message-ID: <172091.c1128154522@nixpkgs.nixlore.dev>
In-Reply-To: <172091@nixpkgs.nixlore.dev>
References: <172091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172091#issuecomment-1128154522
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whats wrong about this?

Unfortunately I didn't find good sources regarding the `contrib/` directory conventions / best practices but AFAIK it just doesn't belong into the same package as the content is contributed by the community and not an "official" part of the software (and it's usually also not maintained by upstream). IMO https://drewdevault.com/2020/06/06/Add-a-contrib-directory.html explains it nicely though (but one may or may not like it). https://9p.io/wiki/plan9/Contrib/index.html is also interesting.

> The completion script is also not part of the standard installation and installed by many distributions from contrib.

Yes, that does indeed seem to be an exception. Ideally, it wouldn't be in the `contrib/` directory anymore.

> Can we please move this discussion to another place?

Sure, feel free to open a dedicated issue to discuss this matter (and please reference it here) ;) That'd be great :)

> It is unlikely that we are going to remove everything from contrib in this PR.

That's fine - I'd just like to avoid making the situation worse than it already is (IMO - that's why a dedicated issue to discuss it in our community would be good).
