From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: init at 3.6.6
Date: Fri, 23 Sep 2022 14:27:28 +0000
Message-ID: <190682.r1118565074@nixpkgs.nixlore.dev>
In-Reply-To: <190682@nixpkgs.nixlore.dev>
References: <190682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190682#pullrequestreview-1118565074
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just noticed there's tests but it seems they're a [somewhat big pile of shell](https://github.com/ldmud/ldmud/blob/cf009941c0aefa593dc353fe62d938a3b0b4bcb5/test/run.sh). Up to you if you wanna add them since they don't seem to set up any environment and are probably only useful for the built-in stuff that should already have been ran for a release.

(Also, the commit hash is cool and it'd be cool to merge now)

Reviewed-by: ckiee <ckiee@users.noreply.github.com>
