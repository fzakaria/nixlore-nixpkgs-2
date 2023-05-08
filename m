From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.lenovo-legion: init at 2023-04-02-16-53-51
Date: Mon, 08 May 2023 12:48:44 +0000
Message-ID: <228506.c1538303788@nixpkgs.nixlore.dev>
In-Reply-To: <228506@nixpkgs.nixlore.dev>
References: <228506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228506#issuecomment-1538303788
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thank you for your thorough reviews!

The last open question is that it seems to be broken when running via `pkexec` in the `.desktop` file. It complains about not being able to load the Qt libraries and therefor crashes. What is the protocol to move this forward? I've done a lot of different takes on this to try to fix it but I'm currently at my wits end and just want to get this merged with or without the `.desktop` file.
