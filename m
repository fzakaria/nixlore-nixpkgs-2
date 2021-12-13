From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koka: 2.3.2 -> 2.3.6
Date: Mon, 13 Dec 2021 13:32:05 +0000
Message-ID: <149286.c992479983@nixpkgs.nixlore.dev>
In-Reply-To: <149286@nixpkgs.nixlore.dev>
References: <149286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149286#issuecomment-992479983
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked and it seems that the problem is clang 7.1.0. Since clang 11 works fine, I'm sending this (single rebuild change) to staging-next which uses clang 11 as the default.
