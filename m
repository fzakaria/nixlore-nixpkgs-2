From: "The-Compiler" <The-Compiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 2.5.0 -> 2.5.1
Date: Thu, 26 May 2022 16:24:54 +0000
Message-ID: <174757.c1138754322@nixpkgs.nixlore.dev>
In-Reply-To: <174757@nixpkgs.nixlore.dev>
References: <174757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174757#issuecomment-1138754322
X-GitHub-Login: The-Compiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @The-Compiler I tried the non-legacy version of pdf.js and it seems to work fine with our qtwebengine on Qt5 despite [qutebrowser/qutebrowser#7108](https://github.com/qutebrowser/qutebrowser/issues/7108). I assume that's because our qtwebengine is based on Chromium 87?

Exactly. It's only an issue with Chromium 83, which is shipped with Windows/macOS releases because there are no binary releases (source-only) for QtWebEngine 5.15.3+.
