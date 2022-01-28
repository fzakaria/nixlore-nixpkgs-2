From: "wakira" <wakira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epgstation crashes on startup
Date: Fri, 28 Jan 2022 14:45:44 +0000
Message-ID: <157148.c1024291028@nixpkgs.nixlore.dev>
In-Reply-To: <157148@nixpkgs.nixlore.dev>
References: <157148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157148#issuecomment-1024291028
X-GitHub-Login: wakira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that somehow node-diskusage is built with nodejs14 while everything else in 16?

with this overlay everything works fine
```
epgstation = super.epgstation.override { nodejs = self.nodejs-14_x; };
```
