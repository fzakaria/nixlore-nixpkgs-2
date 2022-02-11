From: "kouyk" <kouyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivaldi: add libpulseaudio as optional dependency
Date: Fri, 11 Feb 2022 09:50:47 +0000
Message-ID: <157940.c1036033347@nixpkgs.nixlore.dev>
In-Reply-To: <157940@nixpkgs.nixlore.dev>
References: <157940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157940#issuecomment-1036033347
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kouyk Please note (because you said you had a vivaldi update in the pipeline), I also updated vivaldi to 5.1.2567.39-1, locally. It works when called from a result link but does crash on various sites when installed via `environment.systemPackages`. So, there may be some more work to be done, when updating to a new version.

Someone else already updated vivaldi to 5.0.2497.51-1 a few day prior and I've since rebased against nixpkgs/master. Perhaps you would want to give it another shot? I've been daily driving 5.0.2497.51-1 since the day I created this pull request, haven't encountered problem. I installed vivaldi via home-manager, not sure if that makes any notable difference.
