From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: remove wayland and ozone flags
Date: Wed, 31 May 2023 09:26:02 +0000
Message-ID: <235144.r1452620354@nixpkgs.nixlore.dev>
In-Reply-To: <235144@nixpkgs.nixlore.dev>
References: <235144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235144#pullrequestreview-1452620354
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The flags might be required in environments other than GNOME, for example weston and sway. The warning also says that flags are passed on to electron so it does _not_ say they don't do anything.
