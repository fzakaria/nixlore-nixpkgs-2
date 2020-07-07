From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] encourage modifying report
Date: Tue, 07 Jul 2020 17:59:32 +0000
Message-ID: <92612.patch.ec9de267b166@nixpkgs.nixlore.dev>
In-Reply-To: <92612@nixpkgs.nixlore.dev>
References: <92612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92612/commits/ec9de267b166b35253668db2dbac3858923454e9
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/PULL_REQUEST_TEMPLATE.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
index e7145602a972..247b8bb0ba60 100644
--- a/.github/PULL_REQUEST_TEMPLATE.md
+++ b/.github/PULL_REQUEST_TEMPLATE.md
@@ -30,6 +30,7 @@ Requirements:
 - [ ] Tested sucessful built of final PR `GITHUB_TOKEN=<YOUR_TOKEN> nixpkgs-review pr <pr-number>`.
       If suceeded, within the resulting `nix-shell`:
    - [ ] Manually tested execution of all binary files (in `./results/bin/`)
+   - [ ] Include the manual checks and validations you did at the end in `editor ./report.md`
    - [ ] If ok, posted the results: `nix-shell> nixpkgs-review post-result`
 
 - Platform(s), I built on (reviewers, please complement!):
