From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: bugfix: add check for empty file for secrets
Date: Thu, 28 Jul 2022 08:21:18 +0000
Message-ID: <177573.c1197821981@nixpkgs.nixlore.dev>
In-Reply-To: <177573@nixpkgs.nixlore.dev>
References: <177573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177573#issuecomment-1197821981
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't it be a good idea to log something if the secret is empty instead of silently ignoring it?

From my understanding the idea is to generate secrets if they're not provided.

The problem with current behavior just pops up when you had a previous installation of gitea.
