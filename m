From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ELK stack must be upgraded to 7.17.13 at least
Date: Thu, 05 Oct 2023 13:18:32 +0000
Message-ID: <259178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259178
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our current ELK stack has two problems:

- 7.x series ELK, whose EOL is unknown, slated for max(01/08/2023, 9.x series ELK launch date)
- Kibana relies on Node.js 16, 7.17.13 supports Node.js 18

For the upcoming release of NixOS 23.11, it is necessary to *at least* upgrade to 7.17.13, we plan to remove Node.js 16 completely.

Please pick up the pieces @offlinehacker @basvandijk for this release and let me know if you have any blocker.

cc @figsoda (primary release manager for 23.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259178
