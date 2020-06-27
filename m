From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unbreak dsniff by partially reverting a commit to libpcap
Date: Sat, 27 Jun 2020 21:17:22 +0000
Message-ID: <91221.r438725300@nixpkgs.nixlore.dev>
In-Reply-To: <91221@nixpkgs.nixlore.dev>
References: <91221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91221#pullrequestreview-438725300
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can confirm that this fixes the dsniff build.
```
$ nixpkgs-review pr 91221 -p dsniff
…
https://github.com/NixOS/nixpkgs/pull/91221
1 package built:
dsniff
```

Reviewed-by: Flakebi <Flakebi@users.noreply.github.com>
