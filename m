From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Warn about options without type
Date: Thu, 09 Dec 2021 19:32:53 +0000
Message-ID: <127066.c990167556@nixpkgs.nixlore.dev>
In-Reply-To: <127066@nixpkgs.nixlore.dev>
References: <127066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127066#issuecomment-990167556
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the same logic (I think) as with the description which throws a warning as well without the dangers of changing the default type.
It shouldn't change anything for anyone with custom modules (us included) but fail ofborg evaluation because ofborg expects the eval to have no warnings. So this should in the end have no effect for no-nixpkgs projects apart from the warnings.
We could implement an option to disable these warnings (if it annoys enough people in the future) that could also disable the warnings about the descriptions.
