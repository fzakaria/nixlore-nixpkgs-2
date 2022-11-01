From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: fix broken hash
Date: Tue, 01 Nov 2022 14:48:56 +0000
Message-ID: <198938.c1298618882@nixpkgs.nixlore.dev>
In-Reply-To: <198938@nixpkgs.nixlore.dev>
References: <198938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198938#issuecomment-1298618882
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that r-ryantm is a bot account and cannot really respond :-)

I got the old hash on https://github.com/danmar/cppcheck/commit/4a17dcbd36e73d1af0b284c916f4eeea6fe383b6, and currently upstream tag 2.9.1 on https://github.com/danmar/cppcheck/commit/ef1c70f723b5d49fd4e98aaf1e76ba1becdced25. *It can be **possible*** that upstream re-tagged the version. If re-tag & hash mismatch happen again, we may probably ask upstream for clarification :thinking: 

(The build is already failing on hydra and CI failure is about wrong channel)
