From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] types.singleLineStr: strings that don't contain '\n'
Date: Tue, 18 Jan 2022 21:17:35 +0000
Message-ID: <155522.r855982387@nixpkgs.nixlore.dev>
In-Reply-To: <155522@nixpkgs.nixlore.dev>
References: <155522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155522#pullrequestreview-855982387
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this looks better than the first attempt! :) much better chance of getting a helpful error message out of it.

not sure the extra type (in this form) is needed though. `strMatching "[^\n]*"` should work just as well (and be faster during eval). maybe the extra type is warranted if there's enough other instances in tree, haven't checked that yet.
