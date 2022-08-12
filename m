From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sundials: 6.2.0 -> 6.3.0
Date: Fri, 12 Aug 2022 00:44:19 +0000
Message-ID: <186152.c1212624332@nixpkgs.nixlore.dev>
In-Reply-To: <186152@nixpkgs.nixlore.dev>
References: <186152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186152#issuecomment-1212624332
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

errors:
```
scikits/odes/sundials/cvode.c:28403:79: error: too few arguments to function call, expected 4, have 3
      __pyx_v_A = SUNBandMatrix(__pyx_v_N, ((int)__pyx_t_6), ((int)__pyx_t_15));
                  ~~~~~~~~~~~~~                                               ^
```
```
scikits/odes/sundials/cvode.c:29848:62: error: too few arguments to function call, expected 3, have 2
    __pyx_v_NLS = SUNNonlinSol_FixedPoint(__pyx_v_self->y0, 0);
```
```
scikits/odes/sundials/cvode.c:31664:80: error: too few arguments to function call, expected 3, have 2
    __pyx_v_self->y0 = N_VMake_Serial(__pyx_v_N, ((realtype *)__pyx_v_y0->data));
```
