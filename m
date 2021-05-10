From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupytext: fix tests
Date: Mon, 10 May 2021 18:05:02 +0000
Message-ID: <122469.r655925424@nixpkgs.nixlore.dev>
In-Reply-To: <122469@nixpkgs.nixlore.dev>
References: <122469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122469#pullrequestreview-655925424
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds fine for me. There's probably a way to shoe-horn this into pytestCheckHook by using a preCheck to set HOME, but I think this is perfectly clear.
```
Result of `nixpkgs-review pr 122469` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
<details>
  <summary>2 packages built:</summary>
  <ul>
    <li>python38Packages.jupytext</li>
    <li>python39Packages.jupytext</li>
  </ul>
</details>
```

Reviewed-by: rmcgibbo <rmcgibbo@users.noreply.github.com>
