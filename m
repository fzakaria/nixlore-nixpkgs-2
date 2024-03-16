From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansicolors: init at 1.0.2
Date: Sat, 16 Mar 2024 15:35:27 +0000
Message-ID: <244830.c2002022832@nixpkgs.nixlore.dev>
In-Reply-To: <244830@nixpkgs.nixlore.dev>
References: <244830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244830#issuecomment-2002022832
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally I met
```
Traceback (most recent call last):
  File "/nix/store/fcmcdmzxhs014v4x3rdzzvqgn3pwp9zb-luarocks-packages-updater-0.1/bin/..luarocks-packages-updater-wrapped-wrapped", line 219, in <module>
    main()
  File "/nix/store/fcmcdmzxhs014v4x3rdzzvqgn3pwp9zb-luarocks-packages-updater-0.1/bin/..luarocks-packages-updater-wrapped-wrapped", line 215, in main
    editor.run()
  File "/nix/store/fcmcdmzxhs014v4x3rdzzvqgn3pwp9zb-luarocks-packages-updater-0.1/lib/pluginupdate.py", line 561, in run
    getattr(self, command)(args)
  File "/nix/store/fcmcdmzxhs014v4x3rdzzvqgn3pwp9zb-luarocks-packages-updater-0.1/bin/..luarocks-packages-updater-wrapped-wrapped", line 101, in update
    update_plugins(self, args)
  File "/nix/store/fcmcdmzxhs014v4x3rdzzvqgn3pwp9zb-luarocks-packages-updater-0.1/lib/pluginupdate.py", line 785, in update_plugins
    redirects = update()
                ^^^^^^^^
  File "/nix/store/fcmcdmzxhs014v4x3rdzzvqgn3pwp9zb-luarocks-packages-updater-0.1/bin/..luarocks-packages-updater-wrapped-wrapped", line 138, in update
    results = pool.map(_prefetch, sorted_plugin_specs)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yvhwsfbh4bc99vfvwpaa70m4yng4pvpz-python3-3.11.8/lib/python3.11/multiprocessing/pool.py", line 367, in map
    return self._map_async(func, iterable, mapstar, chunksize).get()
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yvhwsfbh4bc99vfvwpaa70m4yng4pvpz-python3-3.11.8/lib/python3.11/multiprocessing/pool.py", line 774, in get
    raise self._value
  File "/nix/store/yvhwsfbh4bc99vfvwpaa70m4yng4pvpz-python3-3.11.8/lib/python3.11/multiprocessing/pool.py", line 125, in worker
    result = (True, func(*args, **kwds))
                    ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yvhwsfbh4bc99vfvwpaa70m4yng4pvpz-python3-3.11.8/lib/python3.11/multiprocessing/pool.py", line 48, in mapstar
    return list(map(*args))
           ^^^^^^^^^^^^^^^^
  File "/nix/store/fcmcdmzxhs014v4x3rdzzvqgn3pwp9zb-luarocks-packages-updater-0.1/bin/..luarocks-packages-updater-wrapped-wrapped", line 201, in generate_pkg_nix
    output = subprocess.check_output(cmd, text=True)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yvhwsfbh4bc99vfvwpaa70m4yng4pvpz-python3-3.11.8/lib/python3.11/subprocess.py", line 466, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yvhwsfbh4bc99vfvwpaa70m4yng4pvpz-python3-3.11.8/lib/python3.11/subprocess.py", line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['luarocks', 'nix', '--maintainers=alerque', 'cldr']' returned non-zero exit status 1.
```
