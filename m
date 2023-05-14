From: "locallycompact" <locallycompact@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab backup restore doesn't work because of store path
Date: Sun, 14 May 2023 09:48:46 +0000
Message-ID: <231818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231818
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The command

```
gitlab-rake gitlab:backup:restore
```

does not work as it fails trying to open a store path as a log file

```
rake aborted!
Errno::EACCES: Permission denied @ rb_sysopen - /nix/store/ax15nk17lry7bx62rz83pvysc796dka3-gitlab-15.9.3/share/gitlab/log/backup_json.log
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231818
