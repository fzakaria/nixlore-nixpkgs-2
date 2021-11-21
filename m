From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: use buildFHSUserEnv to support compilation of boards
Date: Sun, 21 Nov 2021 00:36:45 +0000
Message-ID: <144772.c974732864@nixpkgs.nixlore.dev>
In-Reply-To: <144772@nixpkgs.nixlore.dev>
References: <144772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144772#issuecomment-974732864
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's basically an UX issue with github/git diff display, but it's resolved now. Splitting into separate commits was another option, but there was also issue that the `newScope` is unnecessary and has a potential to slow down eval. I think fixing the current state of this PR would be a better option.
