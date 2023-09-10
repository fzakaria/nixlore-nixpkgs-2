From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nginx: add `application/javascript` to `compressMimeTypes`
Date: Sun, 10 Sep 2023 11:57:54 +0000
Message-ID: <254386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254386
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Copy of commit msg
Although deprecated, this MIME type is still used by various applications and web frameworks which are potentially proxied by nginx.

Examples:
- [Nginx itself](https://hg.nginx.org/nginx/file/tip/conf/mime.types) (thanks @xfix)
- Apps based on ASP.NET Core
- Apps based on http.server (Python)
- https://nixos.org and https://github.com serve all JS as `application/javascript`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/254386
base-commit: 6bb4538e5d034fc071eedeb7a02d4071044646b8
