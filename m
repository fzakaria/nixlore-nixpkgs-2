From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Tue, 17 May 2022 17:32:19 +0000
Message-ID: <120479.c1129135281@nixpkgs.nixlore.dev>
In-Reply-To: <120479@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#issuecomment-1129135281
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree, this should be merged ASAP. Any further improvements can be done in follow-up PRs. Hopefully a committer will show up soon.

eehhmm... i just took a quick look at all the dependencies and remembered that `skia-pathops` was the bazel-pkg i was afraid of. and guess what? it has been packaged! so i was able to init at the most recent version \o/
