From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] citrix_workspace: 22.07.0 -> 22.12.0
Date: Mon, 24 Oct 2022 08:23:12 +0000
Message-ID: <196585.c1288622989@nixpkgs.nixlore.dev>
In-Reply-To: <196585@nixpkgs.nixlore.dev>
References: <196585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196585#issuecomment-1288622989
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


This being merged is fairly important since you can no longer download the exact same version being expected by the previous package it seems. It's no longer present on the page. A slightly older version is but the pkg isn't expecting that.

(Likely not related specifically to this version only):

On another note - this DOES work for me by launching "selfservice" from CLI but fails to load properly running via the .desktop app since it fails with:

```
TLS/SSL support not available; install glib-networking
```

It seems that the .desktop file may need to be patched to use the wrapped version of the selfservice binary.
