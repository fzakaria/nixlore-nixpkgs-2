From: "iopq" <iopq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xray: fix GUI compatibility
Date: Wed, 12 Apr 2023 13:22:40 +0000
Message-ID: <225390.c1505270554@nixpkgs.nixlore.dev>
In-Reply-To: <225390@nixpkgs.nixlore.dev>
References: <225390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225390#issuecomment-1505270554
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This change seems to break direct use of the `xray` package (`service.xray.enable = true; service.xray.settingsFile = ...;`) on NixOS. Maybe we should include both environment variables?
> 
> could you file a bug? I just tested it locally and it's working for me

never mind, I just tested the geosite stuff in config and it is not working
