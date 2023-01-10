From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: make reproducible when GZIP_NO_TIMESTAMPS is set
Date: Tue, 10 Jan 2023 15:31:05 +0000
Message-ID: <209371.c1377448504@nixpkgs.nixlore.dev>
In-Reply-To: <209371@nixpkgs.nixlore.dev>
References: <209371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209371#issuecomment-1377448504
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBH I think it is also useful for end-users to have more reproducible archives by default (and have them opt-out by unsetting source_date_epoch), but I can live with this for now. Too bad we have to expand the stdenv setup script even further for this though...
