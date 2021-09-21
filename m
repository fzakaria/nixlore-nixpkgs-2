From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hors: init at 0.8.2
Date: Tue, 21 Sep 2021 08:51:26 +0000
Message-ID: <138766.r759474002@nixpkgs.nixlore.dev>
In-Reply-To: <138766@nixpkgs.nixlore.dev>
References: <138766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138766#pullrequestreview-759474002
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/138766#issuecomment-923658720)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-138766-1]$ ./results/hors/bin/hors python yaml -n 2 -a
Search stackoverflow link failed with 'DuckDuckGo' search engine, you can try another engine through `-e` argument, or specify `$HORS_ENGINE` env variable to another value
...ew/pr-138766-1]$ ./results/hors/bin/hors -e google csv python -n 2 -a

- Answer from https://stackoverflow.com/questions/67943578/python-and-api-output-to-csv
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
