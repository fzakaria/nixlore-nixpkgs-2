From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] #### Summary of this PR - Add pkg `paperless-ngx` - Remove pkg `paperless-ng` and add alias to `paperless-ngx`. `paperless-ngx` is backwards-compatible to `paperless-ng` and, so far, only contains minor improvements and bugfixes. There's no reason to keep `paperless-ng`, which won't be developed any further. - Rename `services.paperless-ng` to `services.paperless` and use package `paperless-ngx`. This is fully backwards compatible and works seamlessly for existing users of `paperless-ng`.
Date: Mon, 11 Apr 2022 15:56:31 +0000
Message-ID: <168287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168287
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Things done

- [x] built `nixosTests.paperless` on `x86_64-linux`
- [x] manually tested the migration from an instance of
- `services.paperless-ng` to `services.paperless` (`paperless-ngx`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168287
base-commit: 932273493dbe9f946ef744004090fb769186fd20
