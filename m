From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: bugfix: add check for empty file for secrets
Date: Fri, 17 Jun 2022 18:40:31 +0000
Message-ID: <177573.c1159141633@nixpkgs.nixlore.dev>
In-Reply-To: <177573@nixpkgs.nixlore.dev>
References: <177573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177573#issuecomment-1159141633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be a good idea to log something if the secret is empty instead of silently ignoring it?
