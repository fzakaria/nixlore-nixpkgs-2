From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron_24: build from source
Date: Tue, 03 Oct 2023 23:04:49 +0000
Message-ID: <258871.c1745861015@nixpkgs.nixlore.dev>
In-Reply-To: <258871@nixpkgs.nixlore.dev>
References: <258871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258871#issuecomment-1745861015
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Electron 24 goes EOL in 6 days.
I assume we want to remove it once Electron 27 has been released (the same date) in order to not have too much load on the Hydra, and keep the chromium expression maintainable.
