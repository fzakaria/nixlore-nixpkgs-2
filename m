From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wandb: 0.15.3 -> 0.15.5
Date: Mon, 17 Jul 2023 01:41:46 +0000
Message-ID: <243752.c1637272545@nixpkgs.nixlore.dev>
In-Reply-To: <243752@nixpkgs.nixlore.dev>
References: <243752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243752#issuecomment-1637272545
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures:
```
/nix/store/xnb4p97dgrgcp9pymlp3y6kvcfl388gs-python3.10-flax-0.6.5.drv' failed with exit code 1;                                                           
       last 10 log lines:                                                                                                                                                     
       > Processing ./flax-0.6.5-py3-none-any.whl                                                                                                                             
       > Requirement already satisfied: msgpack in /nix/store/kkf3g5j1qn1a46j7qw9hvgp6iyrgjrjr-python3.10-msgpack-1.0.5/lib/python3.10/site-packages (from flax==0.6.5) (1.0.5
)                                                                                                                                                                             
       > Requirement already satisfied: PyYAML>=5.4.1 in /nix/store/hcqpzzv9i0p4bqqilvby9wkms5hgfl41-python3.10-pyyaml-6.0/lib/python3.10/site-packages (from flax==0.6.5) (6.
0)
       > Requirement already satisfied: jax>=0.4.2 in /nix/store/wczc6yfjx0bl33vc7mrrxvqrh341iyis-python3.10-jax-0.4.5/lib/python3.10/site-packages (from flax==0.6.5) (0.4.5)
       > Requirement already satisfied: rich>=11.1 in /nix/store/7zm70kar39kzrspv58sjv3kpm1ynaq9s-python3.10-rich-13.3.5/lib/python3.10/site-packages (from flax==0.6.5) (13.3
.5)
       > Requirement already satisfied: typing-extensions>=4.1.1 in /nix/store/5gn0rsi8k9610cr0vqwcc6vg9sj2z1kw-python3.10-typing-extensions-4.5.0/lib/python3.10/site-package
s (from flax==0.6.5) (4.5.0)
       > Requirement already satisfied: matplotlib in /nix/store/vrcg1wlkza33px9x5glrcjkzg8m5zqmv-python3.10-matplotlib-3.7.1/lib/python3.10/site-packages (from flax==0.6.5) 
(3.7.1)
       > ERROR: Could not find a version that satisfies the requirement orbax (from flax) (from versions: none)
       > ERROR: No matching distribution found for orbax
       > 
       For full logs, run 'nix log /nix/store/xnb4p97dgrgcp9pymlp3y6kvcfl388gs-python3.10-flax-0.6.5.drv'.
error: 1 dependencies of derivation '/nix/store/8hbdb1cxf9b1ci2vqi60ndizws38qyjv-python3.10-dalle-mini-0.1.4.drv' failed to build
error: builder for '/nix/store/k63c6y17mdm9hg9ywwx948yjg8ml2xl5-python3.11-pyemd-0.5.1.drv' failed with exit code 1;
       last 10 log lines:
       > building 'pyemd.emd' extension
       > creating build/temp.linux-x86_64-cpython-311
       > creating build/temp.linux-x86_64-cpython-311/pyemd
       > g++ -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/7mr6k2mfh18hc90j7zlcw7d83gn1wzfz-libxcrypt-4.4.35/include -fPIC -Ipyemd -I/nix/store/k43ppvy4jxbvg65gwi
hsn48c10nnaali-python3-3.11.4/include/python3.11 -I/nix/store/wcgsxyflkp22zllhpprsc0m2zmxyb1ph-python3.11-numpy-1.24.2/lib/python3.11/site-packages/numpy/core/include -c pyem
d/emd.cpp -o build/temp.linux-x86_64-cpython-311/pyemd/emd.o
       > pyemd/emd.cpp:200:12: fatal error: longintrepr.h: No such file or directory
       >   200 |   #include "longintrepr.h"
       >       |            ^~~~~~~~~~~~~~~
       > compilation terminated.
       > error: command '/nix/store/x7n44lfys59k5ajj9w1fkxw5391cnn5v-gcc-wrapper-12.3.0/bin/g++' failed with exit code 1
       > /nix/store/fzb9wy1yz0hn69vxw12954szvrjnjjgk-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/k63c6y17mdm9hg9ywwx948yjg8ml2xl5-python3.11-pyemd-0.5.1.drv'.
error: builder for '/nix/store/j5rmhyqyr2r6fbgpyh4zc260d884n6zr-tensorflow-2.11.1.drv' failed with exit code 1;
       last 10 log lines:
       > bazel-out/k8-opt/bin/external/local_config_python/python_include/pytypedefs.h:22:16: note: forward declaration of 'PyFrameObject' {aka 'struct _frame'}
       >    22 | typedef struct _frame PyFrameObject;
       >       |                ^~~~~~
       > At global scope:
       > cc1plus: note: unrecognized command-line option '-Wno-unknown-warning' may have been intended to silence earlier diagnostics
       > INFO: Elapsed time: 1373.226s, Critical Path: 705.73s
       > INFO: 6753 processes: 814 internal, 5939 local.
       > FAILED: Build did NOT complete successfully
       > FAILED: Build did NOT complete successfully
       > 
       For full logs, run 'nix log /nix/store/j5rmhyqyr2r6fbgpyh4zc260d884n6zr-tensorflow-2.11.1.drv'.
```
are not related

I'll merge tomorrow unless anyone objects?
