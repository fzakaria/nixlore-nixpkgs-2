From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: fix cross compilation
Date: Tue, 30 Nov 2021 16:29:00 +0000
Message-ID: <147986.c982802479@nixpkgs.nixlore.dev>
In-Reply-To: <147986@nixpkgs.nixlore.dev>
References: <147986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147986#issuecomment-982802479
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds are all green: https://hydra.nichi.co/eval/39, lto on riscv is expected to fail as it is not implemented by lld.
