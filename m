From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] staging-next-22.11 - iteration 7 - 2023-04-13
Date: Mon, 17 Apr 2023 09:37:24 +0000
Message-ID: <226003.c1511018948@nixpkgs.nixlore.dev>
In-Reply-To: <226003@nixpkgs.nixlore.dev>
References: <226003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226003#issuecomment-1511018948
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this is the old Stil on a release branch, and maybe the change does indeed slightly change the thing LibreOffice cares about? I don't think this is worse than some of the other tests we have edited out, and I wouldn't expect any useful information about this LO+libxml2 version combination to be spontaneously provided by upstream. So commenting this out sounds fine to me. (I never use release branches, so I don't have any idea whether backporting larger LO bumps is sensible)
