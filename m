From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dockertools: Update doc to use CommonMark
Date: Mon, 18 Jan 2021 17:05:16 +0000
Message-ID: <108914.c762372802@nixpkgs.nixlore.dev>
In-Reply-To: <108914@nixpkgs.nixlore.dev>
References: <108914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108914#issuecomment-762372802
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth We are using Pandoc's Bracketed Spans extension. It seems like it has decent popular support on the CommonMark forums: https://talk.commonmark.org.

You can add an anchor anywhere with `[]{#anchor-id}`, which we are doing in the GNOME section currently.
