From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Netdata, since v1.41.0, includes a new, non-free version of the dashboard
Date: Wed, 15 Nov 2023 15:57:59 +0000
Message-ID: <256964.c1812802654@nixpkgs.nixlore.dev>
In-Reply-To: <256964@nixpkgs.nixlore.dev>
References: <256964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256964#issuecomment-1812802654
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this the reason netdata can't talk to cloud any more?

It seems to me that the actions were overzealous. By all means exclude the minified dashboard, but don't remove the open source connector that connects to the netdata cloud?
