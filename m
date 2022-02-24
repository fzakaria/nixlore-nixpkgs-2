From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Mycroft
Date: Thu, 24 Feb 2022 12:01:31 +0000
Message-ID: <161596.c1049788816@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596#issuecomment-1049788816
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
test/unittests/util/test_download.py .......                             [ 80%]
test/unittests/util/test_file_utils.py ................                  [ 83%]
test/unittests/util/test_format.py .................s                    [ 87%]
test/unittests/util/test_json_helper.py FTraceback (most recent call last):
  File "/nix/store/368jp68jwwm2hfrnm6ilm7d88bidyxzq-python3.9-py-1.11.0/lib/python3.9/site-packages/py/_error.py", line 66, in checked_call
    return func(*args, **kwargs)
FileNotFoundError: [Errno 2] No such file or directory: '/build/source'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/lib/python3.9/runpy.py", line 197, in _run_module_as_main
    return _run_code(code, main_globals, None,
  File "/nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/lib/python3.9/runpy.py", line 87, in _run_code
    exec(code, run_globals)
  File "/nix/store/lf8r0dys9gwmgs5zin9wq08dp60zqq0g-python3.9-pytest-6.2.5/lib/python3.9/site-packages/pytest/__main__.py", line 5, in <module>
    raise SystemExit(pytest.console_main())
  File "/nix/store/lf8r0dys9gwmgs5zin9wq08dp60zqq0g-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/config/__init__.py", line 185, in console_main
    code = main()
  File "/nix/store/lf8r0dys9gwmgs5zin9wq08dp60zqq0g-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/config/__init__.py", line 162, in main
    ret: Union[ExitCode, int] = config.hook.pytest_cmdline_main(
  File "/nix/store/6jzsc03lbg6ch9vpgiqdfx6iv2xxzynp-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_hooks.py", line 265, in __call__
    return self._hookexec(self.name, self.get_hookimpls(), kwargs, firstresult)
  File "/nix/store/6jzsc03lbg6ch9vpgiqdfx6iv2xxzynp-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_manager.py", line 80, in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
  File "/nix/store/6jzsc03lbg6ch9vpgiqdfx6iv2xxzynp-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_callers.py", line 60, in _multicall
    return outcome.get_result()
  File "/nix/store/6jzsc03lbg6ch9vpgiqdfx6iv2xxzynp-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_result.py", line 60, in get_result
    raise ex[1].with_traceback(ex[2])
  File "/nix/store/6jzsc03lbg6ch9vpgiqdfx6iv2xxzynp-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_callers.py", line 39, in _multicall
    res = hook_impl.function(*args)
  File "/nix/store/lf8r0dys9gwmgs5zin9wq08dp60zqq0g-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/main.py", line 316, in pytest_cmdline_main
    return wrap_session(config, _main)
  File "/nix/store/lf8r0dys9gwmgs5zin9wq08dp60zqq0g-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/main.py", line 301, in wrap_session
    session.startdir.chdir()
  File "/nix/store/368jp68jwwm2hfrnm6ilm7d88bidyxzq-python3.9-py-1.11.0/lib/python3.9/site-packages/py/_path/local.py", line 579, in chdir
    py.error.checked_call(os.chdir, self.strpath)
  File "/nix/store/368jp68jwwm2hfrnm6ilm7d88bidyxzq-python3.9-py-1.11.0/lib/python3.9/site-packages/py/_error.py", line 86, in checked_call
    raise cls("%s%r" % (func.__name__, args))
py.error.ENOENT: [No such file or directory]: chdir('/build/source',)
builder for '/nix/store/8iflh784kq50qjbiv8ydwiwj17xy706v-mycroft-core-21.2.2.drv' failed with exit code 1
```
But `/build/source` does exist.
