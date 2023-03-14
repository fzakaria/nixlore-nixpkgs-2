From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: make codesign_allocate available in PATH on aarch64-darwin
Date: Tue, 14 Mar 2023 18:45:47 +0000
Message-ID: <220966.c1468644906@nixpkgs.nixlore.dev>
In-Reply-To: <220966@nixpkgs.nixlore.dev>
References: <220966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220966#issuecomment-1468644906
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failures are all related to `makeScriptWriter` which isn't touched by this PR.
