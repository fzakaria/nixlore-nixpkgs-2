From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Sat, 18 Mar 2023 11:53:16 +0000
Message-ID: <221229.c1474824986@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1474824986
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dzmitry-lahoda I think the issue you're seeing there is probably a broader libGL issue: https://github.com/NixOS/nixpkgs/issues/9415

There's info about possible workarounds in that issue's discussion (like nixGL and so on).
I think that it's a broader issue than this PR, so unless there's something special about anki, I don't think we should block on that.
Do other GL applications run?
