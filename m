From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idrisPackages.protobuf: move to alias set
Date: Mon, 07 Feb 2022 19:37:08 +0000
Message-ID: <158498.r875161228@nixpkgs.nixlore.dev>
In-Reply-To: <158498@nixpkgs.nixlore.dev>
References: <158498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158498#pullrequestreview-875161228
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

ofBorg eval is green ; nixpkgs-review too.

---

On a side note, I wonder how grave it would be if we just removed the protobuf line without a throw or an alias at all?

Code-wise that would be less cumbersome. But the UX for external users of `idrisPackages.protobuf` would be less satisfying, I guess.

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
