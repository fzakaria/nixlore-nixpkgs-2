From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix the syntax error on tt-rss config file
Date: Mon, 06 Dec 2021 20:47:01 +0000
Message-ID: <148696.r824458037@nixpkgs.nixlore.dev>
In-Reply-To: <148696@nixpkgs.nixlore.dev>
References: <148696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148696#pullrequestreview-824458037
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When using unix authentication this generates invalid php:
```
putenv('TTRSS_DB_PASS=' . );                                                                                                                                                            
```
