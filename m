From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] github: use issue forms for templates
Date: Mon, 02 May 2022 14:07:51 +0000
Message-ID: <171258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171258
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Changed the issue templates for the Nixpkgs repository to use [issue forms](https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/syntax-for-issue-forms).
(This GitHub feature is still in beta, but it is available on all public repositories.)

[You can preview the forms here.](https://github.com/danth/nixpkgs/tree/issue-forms/.github/ISSUE_TEMPLATE)

###### Benefits

- Makes the issue submission process even clearer for new contributors.
- Required fields are truly required, and will prevent submission if not completed.

###### Main points for review

- Check whether mentions will work in the single-line `input` element for maintainers - otherwise it must be changed to a `textarea`
- Should we use `markdown` elements to insert even more guidance throughout the templates?
- Is the selection of required vs unrequired fields reasonable? Should more fields be allowed to be left blank?
- Is the list of supported platforms in the packaging request form complete?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/171258
base-commit: 9ff547036a4f99115340fa298f63a1884448d4f6
