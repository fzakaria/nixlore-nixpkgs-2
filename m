From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csview: init at 0.3.8
Date: Thu, 09 Sep 2021 11:21:55 +0000
Message-ID: <137143.r750207784@nixpkgs.nixlore.dev>
In-Reply-To: <137143@nixpkgs.nixlore.dev>
References: <137143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137143#pullrequestreview-750207784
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/137143#issuecomment-915995478)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-137143]$ ./results/csview/bin/csview addresses.csv 
+-----------------------+----------+----------------------------------+-------------+-----+--------+
| John                  | Doe      | 120 jefferson st.                | Riverside   |  NJ |  08075 |
+-----------------------+----------+----------------------------------+-------------+-----+--------+
| Jack                  | McGinnis | 220 hobo Av.                     | Phila       |  PA | 09119  |
| John "Da Man"         | Repici   | 120 Jefferson St.                | Riverside   |  NJ | 08075  |
| Stephen               | Tyler    | 7452 Terrace "At the Plaza" road | SomeTown    | SD  |  91234 |
|                       | Blankman |                                  | SomeTown    |  SD |  00298 |
| Joan "the bone", Anne | Jet      | 9th, at Terrace plc              | Desert City | CO  | 00123  |
+-----------------------+----------+----------------------------------+-------------+-----+--------+

```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
