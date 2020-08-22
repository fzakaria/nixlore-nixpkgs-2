From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutableUsers=false and root.hashedPassword is set, yet nixos-install prompts for password:
Date: Sat, 22 Aug 2020 02:03:23 +0000
Message-ID: <95778.c678579126@nixpkgs.nixlore.dev>
In-Reply-To: <95778@nixpkgs.nixlore.dev>
References: <95778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95778#issuecomment-678579126
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

    users.users."root".initialHashedPassword = "$6...";
    users.users."root".hashedPassword = config.users.users."root".initialHashedPassword;

```

it's still prompting me
