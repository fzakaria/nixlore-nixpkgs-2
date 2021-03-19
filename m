From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/spacecookie: convert into settings-style service module
Date: Fri, 19 Mar 2021 23:34:22 +0000
Message-ID: <107766.c803191273@nixpkgs.nixlore.dev>
In-Reply-To: <107766@nixpkgs.nixlore.dev>
References: <107766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107766#issuecomment-803191273
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #116096 we have spacecookie 1.0.0.0 including a fix for the `curl` flakiness making the test fail! I've reverted the workaround for that in the test and added the new options' description to `settings`.
