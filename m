From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: add patches for CVE-2022-1354 & CVE-2022-1355
Date: Tue, 17 May 2022 17:24:24 +0000
Message-ID: <173327.c1129127746@nixpkgs.nixlore.dev>
In-Reply-To: <173327@nixpkgs.nixlore.dev>
References: <173327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173327#issuecomment-1129127746
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit linked from https://security-tracker.debian.org/tracker/CVE-2022-1355 - this is the same commit that debian have applied in their 4.3.0-7.

Though I note that there is a different commit (https://gitlab.com/libtiff/libtiff/-/commit/c1ae29f9ebacd29b7c3e0c7db671af7db3584bc2, merged via https://gitlab.com/libtiff/libtiff/-/merge_requests/323) which references the issue (https://gitlab.com/libtiff/libtiff/-/issues/400) and looks far more related to the problem. So I guess I should try that one and drop debian a note to let them know they've got the wrong patch.
