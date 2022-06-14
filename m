From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issue Template for Security notifications
Date: Tue, 14 Jun 2022 15:06:35 +0000
Message-ID: <177654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177654
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The security team wants to compose a template to notify maintainers about security issues in their packages.

##### What information should be required by the form:
- Attribute name or module path
- Maintainer references (pinging them in the process)
- Advisory identifier (CVE preferred, also )
- Advisory description (a short description, 
- Advisory references (issues, patches, writeups)

##### Information provided to the maintainers:
- Reference Advisory identifiers in commit messages (e.g `Fixes: CVE-2022-12345`)

##### Meta
- The `security` label must be applied automatically

##### Open questions
- How do prerelease announcements fit into this template?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177654
