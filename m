From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: 0.15.2 -> 0.16.0
Date: Thu, 28 Sep 2023 14:13:48 +0000
Message-ID: <257771.c1739318121@nixpkgs.nixlore.dev>
In-Reply-To: <257771@nixpkgs.nixlore.dev>
References: <257771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257771#issuecomment-1739318121
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any reason the tests are disabled? The `doCheck = false` was set in #94632 when the default value for docheck was changed. I tried to run the tests and on my machine they seem to work.
