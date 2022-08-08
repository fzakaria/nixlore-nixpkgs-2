From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backends: fix udev rule generation
Date: Mon, 08 Aug 2022 19:41:34 +0000
Message-ID: <176412.c1208534759@nixpkgs.nixlore.dev>
In-Reply-To: <176412@nixpkgs.nixlore.dev>
References: <176412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176412#issuecomment-1208534759
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's normal that the udev file is shorter because much of it went to hwdb.... except that we forgot to install the hwdb file...

I opened #185700 to fix that, it's untested:  @nagy can you test it ? @jeeger can you check that it does not regress #147217 ?
