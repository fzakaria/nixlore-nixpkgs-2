From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor: 3.0.3 -> 3.0.4
Date: Thu, 24 Feb 2022 04:39:09 +0000
Message-ID: <160070.c1049488580@nixpkgs.nixlore.dev>
In-Reply-To: <160070@nixpkgs.nixlore.dev>
References: <160070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160070#issuecomment-1049488580
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems `staging-next` `check_interval` was changed a few days ago from 12hrs to 120hr, so didn't need to be concerned about this being evaled and causing new rebuilds on that branch before the revert landed there.
