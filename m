From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acl: 2.3.0 -> 2.3.1
Date: Tue, 13 Apr 2021 22:29:32 +0000
Message-ID: <119069.r635075835@nixpkgs.nixlore.dev>
In-Reply-To: <119069@nixpkgs.nixlore.dev>
References: <119069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119069#pullrequestreview-635075835
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM
* [x] Commit LGTM
* [x] Builds via ``nix-review`` on x86-64-linux: chose to build downstream ``SDL`` because it seemed sufficiently far downstream of ``acl``. It still required rebuilding ~400 packages, including gcc, which all succeeded.

```
1 package built:
SDL
```

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
