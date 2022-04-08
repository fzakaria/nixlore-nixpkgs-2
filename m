From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-rr: fix 'list-git-tags' call
Date: Fri, 08 Apr 2022 13:55:46 +0000
Message-ID: <167603.r936478779@nixpkgs.nixlore.dev>
In-Reply-To: <167603@nixpkgs.nixlore.dev>
References: <167603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167603#pullrequestreview-936478779
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Going to be running update for following packages:
 - cargo-rr-0.1.3

Press Enter key to continue...

Running update for:
 - cargo-rr-0.1.3: UPDATING ...
 - cargo-rr-0.1.3: DONE.

Packages updated!
```

Doesn't seem to be working properly (note there is a 0.2.0 release already: https://github.com/danielzfranklin/cargo-rr/releases/tag/v0.2.0).

Edit: it seems the issue is that upstream changed the tag to have a `v` before the version number. And looking at the `list-git-tags` script, it seems the current code is fine.
