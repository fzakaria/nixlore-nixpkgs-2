From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunistring: 0.9.10 -> 1.0
Date: Fri, 25 Feb 2022 20:16:05 +0000
Message-ID: <159459.c1051202104@nixpkgs.nixlore.dev>
In-Reply-To: <159459@nixpkgs.nixlore.dev>
References: <159459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159459#issuecomment-1051202104
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what’s wrong with x86_64-darwin. I think the upload failed because it had a line for everything in nixpkgs. I’m going to rerun logging everything to a file. Probably won’t get a chance to look at it until tonight EST.
```
Posting result comment on https://github.com/NixOS/nixpkgs/pull/159459
$ git worktree prune
Traceback (most recent call last):
  File "/nix/store/nis9fc5j0vd75a0siv6f6fmvyr6kv8fp-nixpkgs-review-2.6.3/bin/.nixpkgs-review-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/nis9fc5j0vd75a0siv6f6fmvyr6kv8fp-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/__init__.py", line 10, in main
    cli.main(command, args)
  File "/nix/store/nis9fc5j0vd75a0siv6f6fmvyr6kv8fp-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/cli/__init__.py", line 270, in main
    return cast(str, args.func(args))
  File "/nix/store/nis9fc5j0vd75a0siv6f6fmvyr6kv8fp-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/cli/pr.py", line 76, in pr_command
    review.start_review(attrs, path, pr, args.post_result)
  File "/nix/store/nis9fc5j0vd75a0siv6f6fmvyr6kv8fp-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/review.py", line 250, in start_review
    self.github_client.comment_issue(pr, report.markdown(pr))
  File "/nix/store/nis9fc5j0vd75a0siv6f6fmvyr6kv8fp-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/github.py", line 44, in comment_issue
    return self.post(
  File "/nix/store/nis9fc5j0vd75a0siv6f6fmvyr6kv8fp-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/github.py", line 36, in post
    return self._request(path, "POST", data)
  File "/nix/store/nis9fc5j0vd75a0siv6f6fmvyr6kv8fp-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/github.py", line 29, in _request
    resp = urllib.request.urlopen(req)
  File "/nix/store/p3a3117gjb5vwd1f0xbxmwhcq4a6qzqm-python3-3.9.6/lib/python3.9/urllib/request.py", line 214, in urlopen
    return opener.open(url, data, timeout)
  File "/nix/store/p3a3117gjb5vwd1f0xbxmwhcq4a6qzqm-python3-3.9.6/lib/python3.9/urllib/request.py", line 523, in open
    response = meth(req, response)
  File "/nix/store/p3a3117gjb5vwd1f0xbxmwhcq4a6qzqm-python3-3.9.6/lib/python3.9/urllib/request.py", line 632, in http_response
    response = self.parent.error(
  File "/nix/store/p3a3117gjb5vwd1f0xbxmwhcq4a6qzqm-python3-3.9.6/lib/python3.9/urllib/request.py", line 561, in error
    return self._call_chain(*args)
  File "/nix/store/p3a3117gjb5vwd1f0xbxmwhcq4a6qzqm-python3-3.9.6/lib/python3.9/urllib/request.py", line 494, in _call_chain
    result = func(*args)
  File "/nix/store/p3a3117gjb5vwd1f0xbxmwhcq4a6qzqm-python3-3.9.6/lib/python3.9/urllib/request.py", line 641, in http_error_default
    raise HTTPError(req.full_url, code, msg, hdrs, fp)
urllib.error.HTTPError: HTTP Error 422: Unprocessable Entity
```
