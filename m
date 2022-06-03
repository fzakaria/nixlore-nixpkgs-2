From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hedgedoc does not build on master
Date: Fri, 03 Jun 2022 15:12:14 +0000
Message-ID: <176127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176127
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as mentioned in #175972 

(in node_modules/sqlite3)
```
npm run install --build-from-source --nodedir=/nix/store/nbayk94b9w60mgdq9640241jr24hrdw4-nodejs-16.15.1/include/node
```

exits with code 243

responsible commit is e6188b65767b0cbce493dc9724e55ca005284331

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176127
