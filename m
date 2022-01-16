From: "ZenithalHourlyRate" <ZenithalHourlyRate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: make NIX_AUTO_RUN work when multiple choices
Date: Sun, 16 Jan 2022 10:30:37 +0000
Message-ID: <155158.c1013849768@nixpkgs.nixlore.dev>
In-Reply-To: <155158@nixpkgs.nixlore.dev>
References: <155158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155158#issuecomment-1013849768
X-GitHub-Login: ZenithalHourlyRate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are aware that this program will no longer work when channels are deprecated? 
> See #39789

Thanks for refering to that issue.

I think even with that deprecation this PR is OK. We still need some `command-not-found` wrapper, after all. Before deprecation we wrap around sqlite, after deprecation we can wrap around nix-index. Just a change of the frontend. The actual handling logic is the same.
