From: "solardiz" <solardiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkrg: init at 0.9.5
Date: Tue, 25 Oct 2022 18:02:38 +0000
Message-ID: <159830.c1290948898@nixpkgs.nixlore.dev>
In-Reply-To: <159830@nixpkgs.nixlore.dev>
References: <159830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159830#issuecomment-1290948898
X-GitHub-Login: solardiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, why this versions range? -

```
  broken = kernel.kernelOlder "5.10" || kernel.kernelAtLeast "6.1";
```

I am aware of LKRG 0.9.5 being broken on the upcoming Linux 6.1 (already fixed in LKRG git), but LKRG should work fine on kernels below 5.10 (starting with RHEL7's "3.10" branch).
