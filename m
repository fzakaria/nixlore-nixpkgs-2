From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: update providers
Date: Sun, 02 Jan 2022 13:15:25 +0000
Message-ID: <153201.c1003714524@nixpkgs.nixlore.dev>
In-Reply-To: <153201@nixpkgs.nixlore.dev>
References: <153201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153201#issuecomment-1003714524
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this PR is merged, `["cloudstack", "segment", "vthunder"]` are the only providers that don't have a `provider-source-address`. I propose that those get removed so we can remove the old support.
