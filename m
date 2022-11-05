From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 251.5 -> 251.7
Date: Sat, 05 Nov 2022 07:28:25 +0000
Message-ID: <199618.c1304430493@nixpkgs.nixlore.dev>
In-Reply-To: <199618@nixpkgs.nixlore.dev>
References: <199618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199618#issuecomment-1304430493
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember musl support breaking multiple times in the history and there was little complaint, but would be happy to see it thrive. FYI, we are currently in the process of releasing 22.11 thus breaking changes (major version bump is certainly one) to systemd (as a release critical package) are restricted until at least 11/14, in other words: we still have plenty of time to get it right. Regarding the lengthy builds, you may ask for a hydra jobset dedicated to this pr from whoever have the privilege to do so.
