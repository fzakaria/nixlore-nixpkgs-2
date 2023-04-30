From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Cimg lockstep
Date: Sun, 30 Apr 2023 20:37:49 +0000
Message-ID: <228986.c1529134110@nixpkgs.nixlore.dev>
In-Reply-To: <228986@nixpkgs.nixlore.dev>
References: <228986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228986#issuecomment-1529134110
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not see other changes than bump and some trivial formatting changes (`finalAttrs` switch and attribute reordering).

I should have been clearer, I just wanted a second pair of eyes to confirm that there were no functional changes :)

(Also this PR originally moved `gmic_stdlib` into a `let ... in` but that has since been changed back since it would mess up some stuff and make overriding version very difficult)

I'll go ahead and merge if you didn't have any other comments
