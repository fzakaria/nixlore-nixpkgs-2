From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can Systemd 247 "credentials" logic solve secret management for us?
Date: Thu, 10 Jun 2021 13:36:46 +0000
Message-ID: <102397.c858629903@nixpkgs.nixlore.dev>
In-Reply-To: <102397@nixpkgs.nixlore.dev>
References: <102397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102397#issuecomment-858629903
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

very silly question, how do you pass several credentials ?
it seems to me that systemd wants you to define several `LoadCredential` directives.
It won't work with nix right? having several `LoadCredential` attributes as part of serviceConfig will generate an error right?
