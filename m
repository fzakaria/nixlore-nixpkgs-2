From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix `nginx`-config for Nextcloud 19 and older
Date: Fri, 30 Oct 2020 16:51:47 +0000
Message-ID: <97666.c719669389@nixpkgs.nixlore.dev>
In-Reply-To: <97666@nixpkgs.nixlore.dev>
References: <97666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97666#issuecomment-719669389
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I updated my nextcloud(18) to 504f993df9a5ca63317fe9c859df19daad30aa14 but still it is not working, as you can see for yourself: https://cloud.beyermatthi.as 

Do I have to add something in my configuration as well? Unfortunately, I cannot downgrade anymore as nextcloud refuses to start then.

Edit: neither the nginx nor the nextcloud logs tell me _anything_ about what's going on!
