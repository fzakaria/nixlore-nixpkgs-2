From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atomEnv: remove pointless GConf dependency
Date: Thu, 07 Apr 2022 20:13:31 +0000
Message-ID: <166084.r935626537@nixpkgs.nixlore.dev>
In-Reply-To: <166084@nixpkgs.nixlore.dev>
References: <166084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166084#pullrequestreview-935626537
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it'll be necessary to test each package that uses `atomEnv`. Old Electron versions require gconf and will fail to start otherwise.
