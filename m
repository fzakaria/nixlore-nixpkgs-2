From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgresqlPackages.age fails to build: error: void value not ignored as it ought to be
Date: Wed, 20 Oct 2021 22:06:39 +0000
Message-ID: <142427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142427
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra also sees the failure: https://hydra.nixos.org/build/155845961

```
src/backend/catalog/ag_graph.c:67:15: error: void value not ignored as it ought to be
   67 |     graph_oid = CatalogTupleInsert(ag_graph, tuple);
      |               ^
```

Probably an API drift of the dependency?

### Notify maintainers

None.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: postgresqlPackages.age
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142427
