From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtprotoproxy: 1.1.0 -> 1.1.1
Date: Mon, 22 Aug 2022 09:54:49 +0000
Message-ID: <183549.c1222123147@nixpkgs.nixlore.dev>
In-Reply-To: <183549@nixpkgs.nixlore.dev>
References: <183549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183549#issuecomment-1222123147
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Is this behavior inteded?
```
[nix-shell:~/.cache/nixpkgs-review/pr-183549-1]$ ./results/mtprotoproxy/bin/mtprotoproxy 
Traceback (most recent call last):
  File "/nix/store/ncqc44hd4bl93qvvh147q3gndzgl6ck5-mtprotoproxy-1.1.1/bin/.mtprotoproxy-wrapped", line 2366, in <module>
    main()
  File "/nix/store/ncqc44hd4bl93qvvh147q3gndzgl6ck5-mtprotoproxy-1.1.1/bin/.mtprotoproxy-wrapped", line 2312, in main
    init_config()
  File "/nix/store/ncqc44hd4bl93qvvh147q3gndzgl6ck5-mtprotoproxy-1.1.1/bin/.mtprotoproxy-wrapped", line 107, in init_config
    conf_dict = runpy.run_module("config")
  File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/runpy.py", line 220, in run_module
    mod_name, mod_spec, code = _get_module_details(mod_name)
  File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/runpy.py", line 140, in _get_module_details
    raise error("No module named %s" % mod_name)
ImportError: No module named config
```
