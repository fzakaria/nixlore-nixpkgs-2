From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: add a section about including patches
Date: Wed, 09 Aug 2023 22:13:22 +0000
Message-ID: <246766.c1672231615@nixpkgs.nixlore.dev>
In-Reply-To: <246766@nixpkgs.nixlore.dev>
References: <246766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246766#issuecomment-1672231615
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I take a look at the PRs referenced in here, e.g. #246838, then I really fail to see how a comment `Fix path to ps2pdf binary` is bringing any additional value when the path to the patch one line below exactly says the same, i.e. `fix-ps2pdf-path.patch`.

In fact, this is a good example of where a patch-file is pretty well-named and the comment above only exists for the sake of a guideline IMHO.

What I want to say is, I'm not sure anymore if this is really good to be a _hard_ rule. If the naming is sufficient and there's nothing else important to say (e.g. "remove this patch on the next major version upgrade") then I don't see any value of adding such a comment. This is also related to my previous point: when writing a good commit-message, you'll have a useful summary as the name of the patch and all the remaining details are in the file itself.
