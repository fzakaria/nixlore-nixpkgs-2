From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron_17: init at 17.0.0
Date: Sun, 06 Feb 2022 11:32:15 +0000
Message-ID: <158236.c1030813760@nixpkgs.nixlore.dev>
In-Reply-To: <158236@nixpkgs.nixlore.dev>
References: <158236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158236#issuecomment-1030813760
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/158175 shouldn't block this update as it affects Electron 16 as well (i.e., it is already broken and this PR probably doesn't introduce additional Ozone/Wayland regressions while it at least fixes https://github.com/NixOS/nixpkgs/issues/156352).
