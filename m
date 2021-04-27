From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-score: 1.10.1 -> 1.11.0
Date: Tue, 27 Apr 2021 07:48:42 +0000
Message-ID: <120817.r645541610@nixpkgs.nixlore.dev>
In-Reply-To: <120817@nixpkgs.nixlore.dev>
References: <120817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120817#pullrequestreview-645541610
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/120817#issuecomment-827391551)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-120817]$ ./results/kube-score/bin/kube-score 
Usage of kube-score:
kube-score [action] --flags

Actions:
        score   Checks all files in the input, and gives them a score and recommendations
        list    Prints a CSV list of all available score checks
        version Print the version of kube-score
        help    Print this message

Run "kube-score [action] --help" for more information about a particular command                      
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
