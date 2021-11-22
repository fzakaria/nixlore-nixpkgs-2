From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Mon, 22 Nov 2021 20:13:43 +0000
Message-ID: <122420.c975881390@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-975881390
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two additional questions, as I start trying out integrating the proxy stuff for an eventual v3:

1. To @Tarik02: given that it appears that your revised proxy file is appears moderately based on the original patch's file (https://lists.gnu.org/archive/html/qemu-devel/2018-06/msg04656.html), which was excised in the branch here, would it be okay if I re-add the original patch file, modify it using some of your revisions, and then make additional changes to reflect the most recent branch submission, and keep your signed off by? Something like:
```
Signed-off-by: Keno Fischer <email>
[Taras Fomin: - Rebase to master]
Signed-off-by: Taras Fomin <email>
[Will Cohen: - Rebase to master]
Signed-off-by: Will Cohen <email>
```
If not, I can just go directly off of the original patch's and rework from scratch, though it does seem like a fair bit has changed in the last 3 years.

2. I'm also noticing that a moderate amount of review was given to the original v3 patch (https://lists.gnu.org/archive/html/qemu-devel/2018-06/msg04643.html), and not all of it seems to have been 100% taken (https://lists.gnu.org/archive/html/qemu-devel/2018-06/msg07400.html, for example). @mroi I assume the answer is "not entirely" -- did you review all of the reviewers' comments from v3 and incorporate those accordingly? I'll probably want to do some additional changes there, just so that the same comments don't all necessarily come back.
