From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opentelemetry-collector-contrib: 0.78.0 -> 0.87.0
Date: Wed, 20 Sep 2023 08:27:56 +0000
Message-ID: <255969.r1635015605@nixpkgs.nixlore.dev>
In-Reply-To: <255969@nixpkgs.nixlore.dev>
References: <255969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255969#pullrequestreview-1635015605
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the update.

Can you update your PR title and commit to match contributing
`update opentelemetry-collector-contrib: v0.78.0 -> v0.85.0` -> `opentelemetry-collector-contrib: 0.78.0 -> 0.85.0`

Also why are you removing `CGO_ENABLED = 0;`?
We've had issues in the past when we've not had this set and that README item still requires it to be disabled AKA what we have so I don't think that position has changed

CC: @uri-canva
