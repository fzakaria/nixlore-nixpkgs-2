From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Issue 197704 smokeping forbidden landing page
Date: Tue, 25 Oct 2022 13:57:40 +0000
Message-ID: <197743.c1290605321@nixpkgs.nixlore.dev>
In-Reply-To: <197743@nixpkgs.nixlore.dev>
References: <197743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197743#issuecomment-1290605321
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not know if `homeMode = "755";` also applies for already-existing home directories.

If not, users may have to manually run:

```sh
chmod 755 /var/lib/smokeping
```

for existing servers.
