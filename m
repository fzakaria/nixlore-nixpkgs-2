From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: fix sandboxed builds on darwin
Date: Thu, 23 Feb 2023 15:15:44 +0000
Message-ID: <217587.c1441960493@nixpkgs.nixlore.dev>
In-Reply-To: <217587@nixpkgs.nixlore.dev>
References: <217587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217587#issuecomment-1441960493
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I'm certainly confused about is why the behavior differs between macOS and Linux -- if I recall correctly from stracing it, ICU never tries to access the data files on Linux. I'll look into it a bit more before merging this, to see if I can come up with anything better.
