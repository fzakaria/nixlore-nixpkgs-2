From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scripted networking doesn't start macvlans
Date: Mon, 29 Jun 2020 07:32:46 +0000
Message-ID: <91751.c650985630@nixpkgs.nixlore.dev>
In-Reply-To: <91751@nixpkgs.nixlore.dev>
References: <91751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91751#issuecomment-650985630
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is most likely some dependency problem in the scripted networking framework.

Maybe using the networkd backend as a workaround might help?
