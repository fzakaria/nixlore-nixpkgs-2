From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdrview: unstable-2020-12-22 -> unstable-2021-05-30
Date: Wed, 18 Aug 2021 15:06:53 +0000
Message-ID: <134663.r732999662@nixpkgs.nixlore.dev>
In-Reply-To: <134663@nixpkgs.nixlore.dev>
References: <134663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134663#pullrequestreview-732999662
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for this change! Looks good to me:
```
❯ nix shell github:L-as/nixpkgs/647d177240ec1b464312763dfb202ccdc8249b1c#rdrview
❯ man rdrview | head
rdrview(1)                  General Commands Manual                 rdrview(1)

NAME
       rdrview - extract readable content from a webpage

SYNOPSIS
       rdrview  [-v] [-u base-url] [-E encoding] [-A user-agent] [-T template]
       [-c|-H|-M|-B browser] [path|url]

DESCRIPTION

❯ which rdrview
/nix/store/89rlrsflirg6p69p577bwv2jl7dg090r-rdrview/bin/rdrview
❯ rdrview --version
rdrview version 0.1
```

Reviewed-by: djanatyn <djanatyn@users.noreply.github.com>
