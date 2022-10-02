From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: fix with openssl 3
Date: Sun, 02 Oct 2022 20:36:51 +0000
Message-ID: <191494.c1264728167@nixpkgs.nixlore.dev>
In-Reply-To: <191494@nixpkgs.nixlore.dev>
References: <191494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191494#issuecomment-1264728167
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that after #193047 you can simply `inherit src patches;` in fetchYarnDeps
