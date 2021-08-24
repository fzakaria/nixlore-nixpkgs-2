From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regexploit: init at 1.0.0
Date: Tue, 24 Aug 2021 21:50:47 +0000
Message-ID: <135584.c905000649@nixpkgs.nixlore.dev>
In-Reply-To: <135584@nixpkgs.nixlore.dev>
References: <135584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135584#issuecomment-905000649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Were you not tempted to add it as a python module with a `toPythonApplication` to allow python users to access it as a module?

For script only packages we don't do this as it allows us to overwrite depedencies more easily. It can always be converted later on.
