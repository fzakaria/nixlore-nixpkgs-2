From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: add package-option
Date: Fri, 31 Mar 2023 12:04:05 +0000
Message-ID: <213482.c1491825378@nixpkgs.nixlore.dev>
In-Reply-To: <213482@nixpkgs.nixlore.dev>
References: <213482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213482#issuecomment-1491825378
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SebTM yeah, no worries, that just happens sometimes and isn't really your fault.

Tbh I'm not even sure if our current automation can ping module maintainers (it works pretty well for packages but it didn't ping me on the other PR either; IIRC it used to work somewhat reliably in the past though but that was probably directly through GitHub at that time).

> Is there something left to improve/cases to cover?

I don't think so - it LGTM (I didn't spend that much thought on it though), at least for now :)
Did you by any chance also update the Home Manager documentation? (It seems like a good idea to mention the relevant/recommended NixOS configuration there as the lack of `sway.enable = true` often seems to cause quite a few issues.)
