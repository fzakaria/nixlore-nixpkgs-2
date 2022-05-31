From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inconsistent Mosquitto ACL rules
Date: Tue, 31 May 2022 21:41:18 +0000
Message-ID: <174971.c1142665409@nixpkgs.nixlore.dev>
In-Reply-To: <174971@nixpkgs.nixlore.dev>
References: <174971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174971#issuecomment-1142665409
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's intentional. pattern acls are not scoped to users, so they're only valid in the global acl:

> The substitution pattern must be the only text for that level of hierarchy. Pattern ACLs apply to all users even if the "user" keyword has previously been given.
