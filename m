From: "Vandivier" <Vandivier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dbeaver: hash mismatch
Date: Mon, 15 Feb 2021 19:02:12 +0000
Message-ID: <113224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113224
X-GitHub-Login: Vandivier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
similar to https://github.com/NixOS/nixpkgs/issues/81829

but applies to `https://dbeaver.io/files/7.3.5/dbeaver-ce-7.3.5-macos.dmg`

**To Reproduce**
`brew install --cask dbeaver-community`

**Expected behavior**
expect clean install

instead, receive:
```
Error: SHA256 mismatch
Expected: 953e96c1794f5b58dc10045cba799817136590ab66b88657a6f188d314d5a70b
  Actual: 12d7cd6167a411f57ab9ece5f68dbbf0a0c689058836bb52fd0d140e5970217b
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113224
