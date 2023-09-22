From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron: build from source
Date: Fri, 22 Sep 2023 17:29:53 +0000
Message-ID: <254423.c1731789222@nixpkgs.nixlore.dev>
In-Reply-To: <254423@nixpkgs.nixlore.dev>
References: <254423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254423#issuecomment-1731789222
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- added node native API headers derivation, and exposed via `electron.headers`
- Updated info.json for new electron versions: 25.8.1 -> 25.8.2, 26.2.1 -> 26.2.2, 27.0.0-beta.2 -> 27.0.0-beta.4
- Rebased on latest master
- Tested cross-compilation: #256733
- pushed new versions to the binary cache
