From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build(deps): bump zeebe-io/backport-action from 0.0.5 to 0.0.6
Date: Thu, 07 Oct 2021 13:45:59 +0000
Message-ID: <140848.c937808733@nixpkgs.nixlore.dev>
In-Reply-To: <140848@nixpkgs.nixlore.dev>
References: <140848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140848#issuecomment-937808733
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the changelog, we can also remove fetching whole history. 

I'm worried though that timing will get worse be ause we need git changes (merge commit) propagated to the api before this action runs.
