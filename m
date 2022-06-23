From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] offlineimap: remove optional insecure kerberos dependency
Date: Thu, 23 Jun 2022 18:53:30 +0000
Message-ID: <178728.c1164757671@nixpkgs.nixlore.dev>
In-Reply-To: <178728@nixpkgs.nixlore.dev>
References: <178728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178728#issuecomment-1164757671
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

done. we don't really have a warning mechanism, for packages (I think that's what [this RFC](https://github.com/NixOS/rfcs/pull/127) is about), sadly. lets hope nobody uses kerberos for their emails with offlineimap and if they do, lets hope they notice when it breaks.
