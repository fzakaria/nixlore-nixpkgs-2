From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 4.5.4 -> 5.0.2
Date: Mon, 17 Apr 2023 11:41:13 +0000
Message-ID: <224075.c1511183732@nixpkgs.nixlore.dev>
In-Reply-To: <224075@nixpkgs.nixlore.dev>
References: <224075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224075#issuecomment-1511183732
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me without `vendorHash` it does not even start the build.

```
error: either `vendorHash` or `vendorSha256` is required
```

I'll try to have another look later why that error comes up.
