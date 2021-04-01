From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Thu, 01 Apr 2021 21:28:26 +0000
Message-ID: <116074.c812182555@nixpkgs.nixlore.dev>
In-Reply-To: <116074@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#issuecomment-812182555
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, this looks like it was a lot of work to set up! I strongly urge you to reconsider this packaging method. I have used Discourse for many years, and I see they are often changing how their system works quite dramatically, so I expect this packaging method to be a lot of work to maintain.

I think a simpler and more maintainable route is to use the NixOS module system to set up the Docker container provided by upstream.

That said, please don't view this is as me trying to veto inclusion of this particular packaging method, just a warning that you might be getting yourself into a lot of work maintaining it!
