From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2: 2023-08-01 -> 2023-09-01
Date: Thu, 07 Sep 2023 16:00:33 +0000
Message-ID: <253558.r1615778726@nixpkgs.nixlore.dev>
In-Reply-To: <253558@nixpkgs.nixlore.dev>
References: <253558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253558#pullrequestreview-1615778726
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All `re.passthru.tests` (and `onnxruntime` which had a regression because of the previous bump recently[^1]) build properly.

I also manually verified that `chromium` works.

[^1]: https://github.com/NixOS/nixpkgs/pull/251355

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
