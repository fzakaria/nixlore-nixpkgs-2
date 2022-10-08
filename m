From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spark_3_2: 3.2.1 -> 3.2.2
Date: Sat, 08 Oct 2022 10:52:38 +0000
Message-ID: <194748.c1272291849@nixpkgs.nixlore.dev>
In-Reply-To: <194748@nixpkgs.nixlore.dev>
References: <194748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194748#issuecomment-1272291849
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the nixos test failure is just down to the `worker` node not being given enough memory, giving it

```
virtualisation.memorySize = 2048;
```

allows it to pass.
