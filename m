From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add attrsets.mainProgram
Date: Sat, 18 Sep 2021 18:37:58 +0000
Message-ID: <138418.c922353450@nixpkgs.nixlore.dev>
In-Reply-To: <138418@nixpkgs.nixlore.dev>
References: <138418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138418#issuecomment-922353450
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like `getMainProgram` is more consistent with the existing `getName`, `getVersion`, and other `get*`s
`mainProgram` is not very ambiguous, but there are `lib.maintainers` and `lib.platforms` which are also meta attributes
