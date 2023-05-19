From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: `verdaccio` npm registry
Date: Fri, 19 May 2023 05:53:00 +0000
Message-ID: <232762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232762
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Package `verdaccio`, an open source npm registry

I've made a very low effort attempt, but parked this while _somewhat_ blocked by pnpm package support:
 - https://github.com/NixOS/nixpkgs/issues/231513

This could be worked around by hosting a separate npm lock file somewhere, fetching that, and use that in `buildNpmPackage`.

WIP meta snippet:

```nix
  meta = with lib; {
    description = "A simple, zero-config-required local private npm registry";
    # TODO: check with packaging guidelines
    longDescription = ''
      Verdaccio is a simple, zero-config-required local private npm registry. No need for an entire database just to get started! Verdaccio comes out of the box with its own tiny database, and the ability to proxy other registries (eg. npmjs.org), caching the downloaded modules along the way. For those looking to extend their storage capabilities, Verdaccio supports various community-made plugins to hook into services such as Amazon's s3, Google Cloud Storage or create your own plugin.
    '';
    homepage = "https://verdaccio.org";
    license = licenses.mit;
  };
```

**Metadata**

* homepage URL: https://verdaccio.org
* source URL: https://github.com/verdaccio/verdaccio
* license: mit
* platforms: inherit from nodejs?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232762
