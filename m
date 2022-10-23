From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable amd_pstate
Date: Sun, 23 Oct 2022 16:14:27 +0000
Message-ID: <197295.r1152331163@nixpkgs.nixlore.dev>
In-Reply-To: <197295@nixpkgs.nixlore.dev>
References: <197295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197295#pullrequestreview-1152331163
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built, booted, and works.

Requires specific params to use over the default acpi driver:

```
kernelParams = [ "amd_pstate.enable=1" "amd_pstate.shared_mem=1" ];
```

Reviewed-by: fabianhjr <fabianhjr@users.noreply.github.com>
