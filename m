From: "dpausp" <dpausp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matomo: matomo-archive-processing is executed with wrong URL parameter
Date: Wed, 05 Jan 2022 18:45:22 +0000
Message-ID: <151992.c1005986254@nixpkgs.nixlore.dev>
In-Reply-To: <151992@nixpkgs.nixlore.dev>
References: <151992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151992#issuecomment-1005986254
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only a problem on NixOS 21.05. It's already fixed on 21.11 with #142803. Setting `services.matomo.hostname` properly changes the URL used for archive processing now.
