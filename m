From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/spacecookie: convert into settings-style service module
Date: Sat, 13 Mar 2021 13:53:14 +0000
Message-ID: <107766.c798411659@nixpkgs.nixlore.dev>
In-Reply-To: <107766@nixpkgs.nixlore.dev>
References: <107766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107766#issuecomment-798411659
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the `curl -f` call is flaky sometimes, I can't reproduce it locally and it doesn't happen on ofborg every time. Maybe we should remove the `succeed` and just check the output for curl to make sure we never block the channel accidentally?

Edit: Done, see also <https://github.com/sternenseemann/spacecookie/issues/42>
