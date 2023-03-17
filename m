From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.hypothesis: run tests
Date: Fri, 17 Mar 2023 20:07:29 +0000
Message-ID: <181518.c1474355333@nixpkgs.nixlore.dev>
In-Reply-To: <181518@nixpkgs.nixlore.dev>
References: <181518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181518#issuecomment-1474355333
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To reduce the runtime closure of any package which uses hypothesis, avoid having to use a version that exports tests altogether

Sorry, I don't get how hypothesis affects the runtime closure of anything, if it is only ever in `nativeCheckInputs`.

In fact with all the indentation changes and refordering I don't see the relevant change anywhere.
