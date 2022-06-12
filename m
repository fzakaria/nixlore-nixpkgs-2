From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgresql_14: (upstream) possible silent data corruption in indexes
Date: Sun, 12 Jun 2022 23:35:24 +0000
Message-ID: <177447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177447
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This issue is more to alert users and keep in our radar to update our expression once upstream releases the fixes (ETA June 16, 2022)

Since the release of PostgreSQL 14.0, there existed an issue with [`CREATE INDEX CONCURRENTLY`](https://www.postgresql.org/docs/current/sql-createindex.html) and [`REINDEX CONCURRENTLY`](https://www.postgresql.org/docs/current/sql-reindex.html) that could cause silent data corruption in indexes. This issue is fixed in the upcoming PostgreSQL 14.4 release.

For more information, please check https://www.postgresql.org/message-id/165473835807.573551.1512237163040609764%40wrigleys.postgresql.org

### Steps To Reproduce
Steps to reproduce the behavior:
1. N/A

### Expected behavior
N/A

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers

@thoughtpolice @danbst @globin @marsam @ivan

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177447
