From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron: build from source
Date: Thu, 14 Sep 2023 07:54:55 +0000
Message-ID: <254423.c1718946868@nixpkgs.nixlore.dev>
In-Reply-To: <254423@nixpkgs.nixlore.dev>
References: <254423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254423#issuecomment-1718946868
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Addressed review comments (in individual commits for easier review)
- Rebased on latest master (since staging-next was merged)
- Removed libgnome-keyring3 dependency and instead set `use_gnome_keyring = false;` for electron <= 25.x; libsecret is already provided by the chromium expression
- Updated info.json for new electron versions 27.0.0-alpha.6 -> 27.0.0-beta.2, 26.2.0 -> 26.2.1, 25.8.0 -> 25.8.1
- pushed new versions to the binary cache
