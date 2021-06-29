From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Situation of gnuradio 3.7
Date: Tue, 29 Jun 2021 11:31:44 +0000
Message-ID: <128620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128620
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While `gnuradio3_7Minimal` builds fine, full gnuradio 3.7 cannot be built on master or release-21.05:
```
error: certifi-2021.05.30 not supported for interpreter python2.7
```

Additionally, dependency `python2.7-Pillow-6.2.2` is marked as insecure.

cc @doronbehar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128620
