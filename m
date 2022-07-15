From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: systemd hardening too restrictive
Date: Fri, 15 Jul 2022 12:34:28 +0000
Message-ID: <181573.c1185501923@nixpkgs.nixlore.dev>
In-Reply-To: <181573@nixpkgs.nixlore.dev>
References: <181573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181573#issuecomment-1185501923
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veehaitch, I agree that if the hardening make github-runner not to work as expected or as "standard" installation, we should remove them or make them optional with new option `enableHardening`  

Do you want it to default to `true`? Maybe better with `false` so it work as expected out of box? 
> Also, it might help with debugging or employing a custom hardening configuration if we add a module option `enableHardening` which defaults to `true`.
