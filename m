From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: 0.26.5 -> 0.27.0
Date: Sun, 05 Feb 2023 02:12:53 +0000
Message-ID: <213978.c1416902241@nixpkgs.nixlore.dev>
In-Reply-To: <213978@nixpkgs.nixlore.dev>
References: <213978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213978#issuecomment-1416902241
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing the `GOFLAGS` eliminates the go dependency. Even without disallowedReferences.

```
─❯ nix-store --query --requisites result-kitten
/nix/store/csjgjjjm9pkv8kb9g643pd1d0nh67cqc-mailcap-2.1.53
/nix/store/mj0wl2j1jdqj1vx1ljdlar8x9kp1bvyc-tzdata-2022g
/nix/store/q74jw84sn7ph8svknlnhcdh3sl9prq5g-iana-etc-20221107
/nix/store/4j28kl4j752rj9bac12xbi6bnfhhha6g-kitty-0.27.0-kitten
```
