From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: fix enableMySQL (use libmysqlclient.dev)
Date: Wed, 12 May 2021 13:39:20 +0000
Message-ID: <122693.c839780619@nixpkgs.nixlore.dev>
In-Reply-To: <122693@nixpkgs.nixlore.dev>
References: <122693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122693#issuecomment-839780619
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this is also broken on release-20.09. Cherry-picking your commit doesn't seem to fix it there, though.

I'm wondering when this broke, must have been a while. The other options defaulting to false seem to still build, at least.
