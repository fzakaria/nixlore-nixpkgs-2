From: "paroxp" <paroxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/prowlarr: add package and datadir options
Date: Sat, 11 Feb 2023 12:27:10 +0000
Message-ID: <215817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215817
X-GitHub-Login: paroxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This should bring Prowlarr a little closer to sonarr and radarr in terms of alignment. Mainly, allows choosing a different source for the package than the stable branch.

**The default value for `dataDir` destination changes.**

Users might want to set their old destination path in the config, or manually move the files:

```
mkdir /tmp/Prowlarr
mv -r /var/lib/prowlarr/* /tmp/Prowlarr
mkdir -p /var/lib/prowlarr/.config
mv -r /tmp/Prowlarr /var/lib/prowlarr/.config
```

###### Things done

Didn't get to testing. Based of a different package.

Resolves #195273

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215817
base-commit: 6693a5229e56439e60dbca1a8e866547951ed2f7
