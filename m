From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ups: add options for essential config files
Date: Fri, 03 Feb 2023 20:19:23 +0000
Message-ID: <213006.c1416359783@nixpkgs.nixlore.dev>
In-Reply-To: <213006@nixpkgs.nixlore.dev>
References: <213006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213006#issuecomment-1416359783
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there some reason to keep these commits separated? I think these should be squashed when the PR is finished, you can still keep the commit titles in the commit message body.

I thought it would be easier to review with multiple commits. I'll squash them once the changes are otherwise ready to merge.

> Have you tried to hook up upsmon even though this PR doesn't do anything automatically?

Yes, I've tested `standalone` and `netclient` modes with `upsmon` calling `upssched`.
