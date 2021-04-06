From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: use db username in db init scripts
Date: Tue, 06 Apr 2021 15:09:03 +0000
Message-ID: <117072.c814198389@nixpkgs.nixlore.dev>
In-Reply-To: <117072@nixpkgs.nixlore.dev>
References: <117072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117072#issuecomment-814198389
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure if this module should handle changing the database username after deployment. The reason I wanted to change the database username is that I know people having a specific schema for database users and 'keycloak' doesn't fit into this schema. But it's not that important to support this.
