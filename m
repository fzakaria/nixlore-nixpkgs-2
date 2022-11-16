From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] mastodon: 3.5.3 -> 3.5.5
Date: Wed, 16 Nov 2022 10:34:06 +0000
Message-ID: <201309.c1316771806@nixpkgs.nixlore.dev>
In-Reply-To: <201309@nixpkgs.nixlore.dev>
References: <201309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201309#issuecomment-1316771806
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ghuntley Woah that sounds bad. At least they weren't able to find an attack on upstream, but only on the Glitch fork:

> After discussing this with the Glitch developer, core Mastodon was not vulnerable to this particular attack since they do not allow title attributes. It was still patched to fix replacement of placeholders such as :verified:.

I'm currently testing and will probably merge in the next minutes.
