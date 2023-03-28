From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctag: init at 1.0.3
Date: Tue, 28 Mar 2023 21:38:02 +0000
Message-ID: <216402.c1487627117@nixpkgs.nixlore.dev>
In-Reply-To: <216402@nixpkgs.nixlore.dev>
References: <216402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216402#issuecomment-1487627117
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak I'm reasonably confident that CI should run fine on Darwin now (let's see in a few minutes).
Please have a look at whether my use of `doCheck` (disabled on Darwin) in deciding whether to build the tests (in `cmakeFlags`) is OK. I can't see why not, but I haven't seen similar logic in Nixpkgs yet. But perhaps that's because compile issues that only affect the tests might be rare.
