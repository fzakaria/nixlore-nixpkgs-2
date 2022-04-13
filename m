From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoll: prevent Makefile from seeing /etc/debian_version
Date: Wed, 13 Apr 2022 10:21:49 +0000
Message-ID: <164069.c1097874462@nixpkgs.nixlore.dev>
In-Reply-To: <164069@nixpkgs.nixlore.dev>
References: <164069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164069#issuecomment-1097874462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The better solution would be to turn on the nix sandbox. 😉 

---

Also Makefile does not exist at that point. Maybe we need to move that to postConfigure or patch in Makefile.in or Makefile.am?

```
substitute(): ERROR: file 'Makefile' does not exist
```
