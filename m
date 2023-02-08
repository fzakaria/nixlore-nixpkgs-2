From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotrue-supabase: 2.44.0 -> 2.47.0
Date: Wed, 08 Feb 2023 21:12:36 +0000
Message-ID: <215367.r1290007842@nixpkgs.nixlore.dev>
In-Reply-To: <215367@nixpkgs.nixlore.dev>
References: <215367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215367#pullrequestreview-1290007842
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

this broke `gotrue version`

```patch
- "-X=github.com/netlify/gotrue/utilities.Version=${version}"
+ "-X=github.com/netlify/gotrue/internal/utilities.Version=${version}"
```
