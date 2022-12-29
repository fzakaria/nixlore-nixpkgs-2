From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] .editorconfig: disallow trailing whitespace for markdown again
Date: Thu, 29 Dec 2022 00:49:30 +0000
Message-ID: <208176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208176
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although trailing whitespace is significant in Markdown, there's no good reason to use that (mis)feature.

Using two trailing spaces to insert a line break makes Pandoc generate a `<literallayout>` instead of a `<para>`, which messes up the wrapping. Instead, you can always just start a new paragraph.

cc @schmittlauch for https://github.com/NixOS/nixpkgs/pull/168012#issuecomment-1104511719 and @adisbladis for https://github.com/NixOS/nixpkgs/pull/171344

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208176
base-commit: ec52b5c4cd8e6125128d553c589e4d60ce6786e2
