From: "dae" <dae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: switch to using qt5
Date: Sat, 12 Aug 2023 09:39:03 +0000
Message-ID: <248367.c1675816156@nixpkgs.nixlore.dev>
In-Reply-To: <248367@nixpkgs.nixlore.dev>
References: <248367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248367#issuecomment-1675816156
X-GitHub-Login: dae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this is a good idea. I'm not aware of issues with the preferences screen in the official Qt6 Anki bundle - can you reproduce it with that? Some deck authors and add-on authors already depend on newer Chromium functionality that is only available in Qt6, so switching to Qt5 (only) may break some installs.
