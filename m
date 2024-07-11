From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X-server crashes on updating xrandr config using muxless nvidia card with external screen
Date: Thu, 11 Jul 2024 09:34:59 +0000
Message-ID: <199024.c2222473414@nixpkgs.nixlore.dev>
In-Reply-To: <199024@nixpkgs.nixlore.dev>
References: <199024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199024#issuecomment-2222473414
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And my recommendation, even though this is a answer no one wants to hear, switch to nouveau, if you have a 10 series or older GPU, get a new one... They will not get open driver support and NVidia had or will drop them from the mainline driver. They're readying for dropping the proprietary **kernel** driver completely which cannot work on 10 series and lower.
