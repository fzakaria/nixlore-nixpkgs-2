From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix decrypting credentials after update
Date: Fri, 26 May 2023 10:01:42 +0000
Message-ID: <233369.c1564137763@nixpkgs.nixlore.dev>
In-Reply-To: <233369@nixpkgs.nixlore.dev>
References: <233369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233369#issuecomment-1564137763
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They do use the system keyring, they just _double encrypt_ on top. I'm not sure why.
