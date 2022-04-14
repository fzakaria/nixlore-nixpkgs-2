From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 0.60.3 -> 0.61.2
Date: Thu, 14 Apr 2022 06:10:49 +0000
Message-ID: <154833.c1098744017@nixpkgs.nixlore.dev>
In-Reply-To: <154833@nixpkgs.nixlore.dev>
References: <154833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154833#issuecomment-1098744017
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Harfbuzz cross-compilation seems to have broken in this update, might investigate later.

```
Program gtkdoc-fixxref found: YES (/nix/store/yglq5bwhn1j3qpgv06hv4nbvgjinwik4-gtk-doc-1.33.2/bin/gtkdoc-fixxref)
Traceback (most recent call last):
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/mesonmain.py", line 146, in run
    return options.run_func(options)
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/msetup.py", line 294, in run
    app.generate()
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/msetup.py", line 185, in generate
    self._generate(env)
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/msetup.py", line 229, in _generate
    intr.run()
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/interpreter/interpreter.py", line 2549, in run
    super().run()
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 148, in run
    self.evaluate_codeblock(self.ast, start=1)
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 173, in evaluate_codeblock
    raise e
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 166, in evaluate_codeblock
    self.evaluate_statement(cur)
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 189, in evaluate_statement
    return self.evaluate_if(cur)
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 272, in evaluate_if
    self.evaluate_codeblock(i.block)
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 173, in evaluate_codeblock
    raise e
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 166, in evaluate_codeblock
    self.evaluate_statement(cur)
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 179, in evaluate_statement
    return self.function_call(cur)
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 454, in function_call
    res = func(node, func_args, kwargs)
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/interpreterbase/decorators.py", line 276, in wrapper
    return f(*nargs, **wrapped_kwargs)
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/interpreterbase/decorators.py", line 573, in wrapper
    return f(*wrapped_args, **wrapped_kwargs)
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/interpreter/interpreter.py", line 2039, in func_subdir
    self.evaluate_codeblock(codeblock)
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 173, in evaluate_codeblock
    raise e
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 166, in evaluate_codeblock
    self.evaluate_statement(cur)
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 183, in evaluate_statement
    return self.method_call(cur)
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 482, in method_call
    res = obj.method_call(method_name, args, kwargs)
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/interpreter/interpreterobjects.py", line 761, in method_call
    ret = method(state, args, kwargs)
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/interpreterbase/decorators.py", line 276, in wrapper
    return f(*nargs, **wrapped_kwargs)
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/interpreterbase/decorators.py", line 573, in wrapper
    return f(*wrapped_args, **wrapped_kwargs)
  File "/nix/store/54pqyk0ni1c1z6ywiba4vf30pa1q8rr8-meson-0.61.2/lib/python3.9/site-packages/mesonbuild/modules/gnome.py", line 1365, in gtkdoc
    t_args.append('--run=' + ' '.join(state.environment.get_exe_wrapper().get_command()))
AttributeError: 'NoneType' object has no attribute 'get_command'

docs/meson.build:50:6: ERROR: Unhandled python exception

    This is a Meson bug and should be reported!
```

Probably an upstream bug.

Edit: reverting meson works, so definitely feels like an upstream meson bug.
Edit 2: fixed by https://github.com/mesonbuild/meson/pull/9841
