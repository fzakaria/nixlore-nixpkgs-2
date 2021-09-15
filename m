From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.file-roller: avoid wrapping the program twice
Date: Wed, 15 Sep 2021 12:46:15 +0000
Message-ID: <137841.r755069583@nixpkgs.nixlore.dev>
In-Reply-To: <137841@nixpkgs.nixlore.dev>
References: <137841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137841#pullrequestreview-755069583
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I noticed that before this change, `file-roller --help` prints:

```
Usage:
  .file-roller-wrapped_ [OPTION?] ? Create and modify an archive

Help Options:
...
```

And now it prints:

```
Usage:
  file-roller [OPTION?] ? Create and modify an archive

Help Options:
...
```

I think this is one of the issues that got fixed in this PR and things work, looks good.

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
