From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: update tests to adapt to matplotlib and sphinx upgrades
Date: Thu, 20 May 2021 23:56:13 +0000
Message-ID: <123698.r664990166@nixpkgs.nixlore.dev>
In-Reply-To: <123698@nixpkgs.nixlore.dev>
References: <123698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123698#pullrequestreview-664990166
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

got another failure:
```
sage -t --random-seed=0 /nix/store/g9qqb1v5yhsnagy9ybf5c6vhlix3xvnr-sage-src-9.3/src/sage/misc/sagedoc.py
**********************************************************************
File "/nix/store/g9qqb1v5yhsnagy9ybf5c6vhlix3xvnr-sage-src-9.3/src/sage/misc/sagedoc.py", line 23, in sage.misc.sagedoc
Failed example:
    with open(docfilename) as fobj:  # optional - dochtml
        for line in fobj:
            if "#sage.symbolic.expression.Expression.numerical_approx" in line:
                print(line)
Expected:
    <span class="sig-name descname"><span class="pre">numerical_approx</span></span><span class="sig-paren">(</span><em class="sig-param"><span class="n"><span class="pre">prec</span></span><span class="o"><span class="pre">=</span></span><span class="def>
Got:
    <code class="sig-name descname"><span class="pre">numerical_approx</span></code><span class="sig-paren">(</span><em class="sig-param"><span class="n"><span class="pre">prec</span></span><span class="o"><span class="pre">=</span></span><span class="def>
    <BLANKLINE>
**********************************************************************
1 item had failures:
   1 of   4 in sage.misc.sagedoc
    [10 tests, 1 failure, 7.67 s]
```
