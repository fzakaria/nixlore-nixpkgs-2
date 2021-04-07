From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: init at 2.2.8
Date: Wed, 07 Apr 2021 20:08:39 +0000
Message-ID: <105087.c815215149@nixpkgs.nixlore.dev>
In-Reply-To: <105087@nixpkgs.nixlore.dev>
References: <105087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105087#issuecomment-815215149
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 
So I think I basically now understand how these files are found, mainly here
https://github.com/STJr/SRB2/blob/master/src/sdl/i_system.c#L2805
and the locations are defined here:
https://github.com/STJr/SRB2/blob/master/src/sdl/i_system.c#L148-L154

So I would remove the check for the cwd and remove every but 1 definition for the nix store?

I am just not sure how to most elegantly patch this? with a normal patch file i don't know where the location in the nix store will be?
