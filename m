From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.coc-flutter: init
Date: Tue, 02 Nov 2021 11:44:00 +0000
Message-ID: <132019.c957362596@nixpkgs.nixlore.dev>
In-Reply-To: <132019@nixpkgs.nixlore.dev>
References: <132019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132019#issuecomment-957362596
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Getting the following when running `./update.py`:

```
920 plugins were checked, 1 plugin(s) could not be downloaded:

lingua-franca.vim: HTTP Error 404: Not Found
Traceback (most recent call last):
  File "/home/farlion/code/nix/nixpkgs/maintainers/scripts/pluginupdate.py", line 471, in prefetch
    plugin, redirect = prefetch_plugin(pluginDesc, cache)
  File "/home/farlion/code/nix/nixpkgs/maintainers/scripts/pluginupdate.py", line 326, in prefetch_plugin
    commit, date = repo.latest_commit()
  File "/home/farlion/code/nix/nixpkgs/maintainers/scripts/pluginupdate.py", line 70, in f_retry
    return f(*args, **kwargs)
  File "/home/farlion/code/nix/nixpkgs/maintainers/scripts/pluginupdate.py", line 124, in latest_commit
    with urllib.request.urlopen(commit_req, timeout=10) as req:
  File "/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/urllib/request.py", line 214, in urlopen
    return opener.open(url, data, timeout)
  File "/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/urllib/request.py", line 523, in open
    response = meth(req, response)
  File "/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/urllib/request.py", line 632, in http_response
    response = self.parent.error(
  File "/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/urllib/request.py", line 561, in error
    return self._call_chain(*args)
  File "/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/urllib/request.py", line 494, in _call_chain
    result = func(*args)
  File "/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/urllib/request.py", line 641, in http_error_default
    raise HTTPError(req.full_url, code, msg, hdrs, fp)
urllib.error.HTTPError: HTTP Error 404: Not Found
```

As for overwrites, it seems to be working fine on NixOS without any.
