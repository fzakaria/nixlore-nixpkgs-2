From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: re-add editorconfig
Date: Thu, 03 Sep 2020 13:12:17 +0000
Message-ID: <96238.c686480322@nixpkgs.nixlore.dev>
In-Reply-To: <96238@nixpkgs.nixlore.dev>
References: <96238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96238#issuecomment-686480322
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to only mark this check as a failure when it has passed before? I don't like that I have to make unrelated formatting changes whenever I'm touching some non-conforming file now.

I'd imagine that it could be done somehow but I don't really see that it would be worth the effort. There are ~22000 files in the repo and ~800 errors in ~500 files. IIRC was about ~1400 errors a week ago.
