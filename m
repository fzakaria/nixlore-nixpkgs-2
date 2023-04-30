From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable Nextcloud notify push daemon
Date: Sun, 30 Apr 2023 23:10:30 +0000
Message-ID: <224258.c1529162153@nixpkgs.nixlore.dev>
In-Reply-To: <224258@nixpkgs.nixlore.dev>
References: <224258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224258#issuecomment-1529162153
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have passwords used in the config the nixos module does inject that lookup function. In the initial PR of notify_push was already a discussion how to handle that, and there was already a suggestion to drop `--glob-config` https://github.com/NixOS/nixpkgs/pull/201780#discussion_r1050234856

I dont remember why it was not done there, i basically withed to non password authentication (as everything is running on the same machine anyways, so using the socket solved the issue back then, so i forgot about it).
