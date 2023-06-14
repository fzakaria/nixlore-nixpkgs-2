From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Wed, 14 Jun 2023 23:28:49 +0000
Message-ID: <236295.c1592121737@nixpkgs.nixlore.dev>
In-Reply-To: <236295@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#issuecomment-1592121737
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I couldn't figure out how to do authentication with the database though, so I added this part:
> 
> ```nix
>     systemd.services.lemmy.serviceConfig = {
>       User = "lemmy";
>       DynamicUser = lib.mkForce false;
>     };
> ```

You definitely shouldn't need to do this to use peer authentication.
