From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pidgin doesn't connect to jabber servers with letsencrypt certificates
Date: Wed, 13 Oct 2021 16:45:28 +0000
Message-ID: <141537.c942493736@nixpkgs.nixlore.dev>
In-Reply-To: <141537@nixpkgs.nixlore.dev>
References: <141537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141537#issuecomment-942493736
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, various kinds of SW have apparently problem with the LE defaulting to a chain that still contains the expired cert (even though there's also another one that's among the normally trusted root set).
