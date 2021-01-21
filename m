From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Google set to limit Chromium usage of Google APIs
Date: Thu, 21 Jan 2021 00:11:47 +0000
Message-ID: <110245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110245
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this blog post [1], Google states that after March 15, 2021, they will be limiting access to various Google APIs that they are now describing as "private" and "only intended for Google's use".  The most notable of this apparently includes "Chrome sync" which allows syncing bookmarks / browser history / etc. across multiple browsers logged-in to a given Google account.

Additionally, emails [2] have been sent out to chromium maintainers from other Linux distros stating that users of their chromium-based browser will no longer be able to sign in to their Google accounts.  They recommend these chromium-based browsers remove `google_default_client_id` and `google_default_client_secret` from the build configuration, or alternatively, set `--allow-browser-signin=false` at startup.

@edolstra  Did we get a similar email as the one shown in [2]?

[1] https://blog.chromium.org/2021/01/limiting-private-api-availability-in.html
[2] https://groups.google.com/a/chromium.org/g/chromium-packagers/c/SG6jnsP4pWM/m/HdoGEO0qCwAJ

CC @primeos @thefloweringash @bendlas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110245
