From: "rofrol" <rofrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: investigate using jdupes/fdupes to reduce package sizes
Date: Sun, 28 Nov 2021 21:36:43 +0000
Message-ID: <147329.c981156465@nixpkgs.nixlore.dev>
In-Reply-To: <147329@nixpkgs.nixlore.dev>
References: <147329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147329#issuecomment-981156465
X-GitHub-Login: rofrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://www.virkki.com/jyri/articles/index.php/duplicate-finder-performance-2018-edition/
  - c https://github.com/jvirkki/dupd
- https://news.ycombinator.com/item?id=28345810 
  - go https://github.com/andmarios/duphard
  - rust https://github.com/pkolaczk/fclones
  - go https://github.com/qarmin/czkawka
  - python https://github.com/karteum/kindfs
  - c++ https://github.com/hpc/mpifileutils/tree/master/src/ddup
- https://unix.stackexchange.com/questions/3037/is-there-an-easy-way-to-replace-duplicate-files-with-hardlinks
  - c https://git.kernel.org/pub/scm/utils/util-linux/util-linux.git/tree/misc-utils/hardlink.c
  - btrfs https://btrfs.wiki.kernel.org/index.php/Deduplication
