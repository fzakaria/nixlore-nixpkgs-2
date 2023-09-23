From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: enable path guiding support; openpgl: init at 0.5.0
Date: Sat, 23 Sep 2023 17:31:10 +0000
Message-ID: <256760.c1732371071@nixpkgs.nixlore.dev>
In-Reply-To: <256760@nixpkgs.nixlore.dev>
References: <256760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256760#issuecomment-1732371071
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reviews! Have addressed review comments; see [diff](https://github.com/NixOS/nixpkgs/compare/4beb724172545993e5a36526cbbb3b857853ad75..415aab4ae04a1bed5736acc18cf2827f69b8c078).

The closure size change is small: 1318065120 B → 1320135472 B (+1.98 MiB)

```
nix store diff-closures /nix/store/mbzpgcqssixjsxz7q2lndn9m6ksqf0jn-blender-3.6.2 /nix/store/a93mlpi5qd4x0caa3wjd7aqfh8yp3cnp-blender-3.6.2
blender: +81.4 KiB
openpgl: ∅ → 0.5.0, +1402.0 KiB
tbb: ∅ → 2021.8.0, +538.5 KiB
```
