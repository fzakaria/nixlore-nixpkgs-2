From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser fails to start with webkit backend
Date: Thu, 16 Jul 2020 16:38:58 +0000
Message-ID: <93273.c659531086@nixpkgs.nixlore.dev>
In-Reply-To: <93273@nixpkgs.nixlore.dev>
References: <93273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93273#issuecomment-659531086
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info regarding the readme and webkit.

I'm pretty new to nixpks. Let me now if this would be a viable solution: https://github.com/con-f-use/nixpkgs/commit/0e0960f5c30898448a402e6d3ffe1f86ca9a9ffe and I'll make the PR. Also, where should I branch off of and what should be the target branch for my PR.
It is the best I could come up with, because webkit and webengine depend on to different versions of qt5 so, we cannot easily have qutebrowser depend on both.
