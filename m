From: "alexprivalov" <alexprivalov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] twingate: init at 1.0.60
Date: Tue, 18 Oct 2022 14:36:23 +0000
Message-ID: <144455.c1282499734@nixpkgs.nixlore.dev>
In-Reply-To: <144455@nixpkgs.nixlore.dev>
References: <144455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144455#issuecomment-1282499734
X-GitHub-Login: alexprivalov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My organization also uses `twingate` and I tried the PR.
> 
> I got an error ![image](https://user-images.githubusercontent.com/204514/196160989-e84d491b-0c8b-4cd5-a93c-d006e7c2e2fa.png)
> 
> ......
> 
> Figured out that the `twingate setup` fails if `/etc/twingate` folder is missing. Once added I got a connection.

@brodul Did you enable service(`services.twingate.enable = true;`) in /etc/nixos/configuration.nix?
Could you please share how did you setup twingate?
