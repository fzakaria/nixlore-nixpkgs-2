From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading timescaledb plugin causes issues with ensureDatabases/ensureUsers
Date: Thu, 16 Apr 2026 17:09:12 +0000
Message-ID: <214367.c4261990945@nixpkgs.nixlore.dev>
In-Reply-To: <214367@nixpkgs.nixlore.dev>
References: <214367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214367#issuecomment-4261990945
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing out the oneshot option that is documented, guessing that could be helpful. Can you clarify on why automatic updates is not a good idea? It seems like if nixpkgs did not update the extension, then nothing happens, but if nixpkgs did update the extension, then the install will be broken until this is run?
