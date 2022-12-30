From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nginx: fix config validation with hostnames in proxy_pass
Date: Fri, 30 Dec 2022 21:14:03 +0000
Message-ID: <207413.c1368092233@nixpkgs.nixlore.dev>
In-Reply-To: <207413@nixpkgs.nixlore.dev>
References: <207413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207413#issuecomment-1368092233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can make it work with what is arguably an ugly pile of hacks. If you think this is too hacky, we can revert introducing the validation. I am also hesitating, other opinions welcome.

To be honest the cleanest solution would probably be to change the nginx code to better fit our usecase and try to upstream that.
