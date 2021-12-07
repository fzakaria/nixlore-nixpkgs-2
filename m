From: "MasseR" <MasseR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix the syntax error on tt-rss config file
Date: Tue, 07 Dec 2021 07:13:13 +0000
Message-ID: <148696.c987633533@nixpkgs.nixlore.dev>
In-Reply-To: <148696@nixpkgs.nixlore.dev>
References: <148696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148696#issuecomment-987633533
X-GitHub-Login: MasseR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When using unix authentication this generates invalid php:
> 
> ```
> putenv('TTRSS_DB_PASS=' . );                                                                                                                                                            
> ```

How are you configuring tt-rss to get that output? Omitting the password entirely?
