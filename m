From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: joplin-desktop in release branch too old to talk to joplin android app
Date: Thu, 07 Oct 2021 07:54:48 +0000
Message-ID: <140839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140839
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using joplin-desktop on my laptop (nixpks release-20.05) and the android app, and I can no longer sync (“Error: Sync version of the target (3) is greater than the version supported by the client (2). Please upgrade your client.”). It seems that Joplin 2 is out and has changed the protocol, and the android app has been upgraded. Joplin 2 is in nixpkgs `master`, but not in the release branch.

Especially for a syncing app like this, I wonder if compatibility with other apps like this is sufficient reason to upgrade joplin even on the stable channel?: Or offer joplin2 in addition? WDYT, @JesusMtnez @hugoreeves @seandheath?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140839
