From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix some src hashes found while reviewing #220237
Date: Mon, 13 Mar 2023 21:19:49 +0000
Message-ID: <221014.r1337972155@nixpkgs.nixlore.dev>
In-Reply-To: <221014@nixpkgs.nixlore.dev>
References: <221014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221014#pullrequestreview-1337972155
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Oh thanks!! It looks like for debugpy, they force pushed a change to 1.6.6:
```diff
diff -r /nix/store/8llkkbzbmidqrm3fx5jq2fsk22s4pcln-source/src/debugpy/_version.py /nix/store/39mf1s92cfy8zczn12nd5596as7dbfi9-source/src/debugpy/_version.py
28c28
<     git_refnames = " (HEAD -> main, tag: v1.6.6)"
---
>     git_refnames = " (tag: v1.6.6)"
```

Reviewed-by: kira-bruneau <kira-bruneau@users.noreply.github.com>
