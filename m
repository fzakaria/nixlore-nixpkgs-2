From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea ssh with a custom domain
Date: Sat, 21 Aug 2021 09:22:35 +0000
Message-ID: <135034.c903088604@nixpkgs.nixlore.dev>
In-Reply-To: <135034@nixpkgs.nixlore.dev>
References: <135034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135034#issuecomment-903088604
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ssh doesn't have knowledge of a domain (it's a lower level protocol) - if your DNS records are properly set up and you still can't clone from the domain that might be an issue with the port or firewall settings.

Gitea's `SSH_DOMAIN` only has the purpose of showing the domain in the frontend.
