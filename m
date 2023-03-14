From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.strings: Prevent paths as inputs in some functions
Date: Tue, 14 Mar 2023 23:23:28 +0000
Message-ID: <221204.c1468998940@nixpkgs.nixlore.dev>
In-Reply-To: <221204@nixpkgs.nixlore.dev>
References: <221204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221204#issuecomment-1468998940
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm yeah I guess it's a breaking change, even if the code we break is certainly a bug (in case of `hasPrefix`), or unnecessary (in case of `normalizePath`).

I changed the errors to a warning instead and added some more explanatory text to them.
