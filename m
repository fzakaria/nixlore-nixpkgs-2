From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_23.11_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 30 Oct 2023 02:58:54 +0000
Message-ID: <259040.c1784399179@nixpkgs.nixlore.dev>
In-Reply-To: <259040@nixpkgs.nixlore.dev>
References: <259040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259040#issuecomment-1784399179
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It may seem impatient (since I recently got reviews), but It's almost 2 days away from feature freeze and I would really like to see my PR merged (#257780).

No worries!

Looking at the changes, looks like the only breaking change is `blender-with-packages -> blender.withPackages`. If you think it might make it easier to review, taking this out into a new PR could be an option, and the rest of the changes can go in after feature freeze.

Great work on the PR, I would love to see it in 23.11!
