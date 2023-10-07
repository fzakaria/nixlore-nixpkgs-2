From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: add labels option
Date: Sat, 07 Oct 2023 06:01:13 +0000
Message-ID: <259240.c1751613459@nixpkgs.nixlore.dev>
In-Reply-To: <259240@nixpkgs.nixlore.dev>
References: <259240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259240#issuecomment-1751613459
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, and welcome! :tada:

Have you given any thought to representing the labels as an attrset instead of a list? It appears a more natural fit to me at first glance. I'm guessing you modelled this after `volumes` but if you read its description, it has a specific reason for no using an attrset, which may not apply here.

I'd like to hear your thoughts. :)
