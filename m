From: "andyrichardson" <andyrichardson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.hashicorp.terraform: Init at 2.3.0
Date: Tue, 26 Jan 2021 10:25:25 +0000
Message-ID: <110505.c767449146@nixpkgs.nixlore.dev>
In-Reply-To: <110505@nixpkgs.nixlore.dev>
References: <110505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110505#issuecomment-767449146
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When you install the extension and you open a `.tf` file it will try to download the language server

Ahh thanks for explaining - so the issue is that it tries to write to our immutable extension dir. That makes sense 👍 

I was assuming the language server was external (similar to how TS works)
