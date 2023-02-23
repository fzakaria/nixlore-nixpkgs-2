From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `rover` 0.5.1 -> 0.11.0, with darwin support
Date: Thu, 23 Feb 2023 01:38:28 +0000
Message-ID: <215180.r1310512024@nixpkgs.nixlore.dev>
In-Reply-To: <215180@nixpkgs.nixlore.dev>
References: <215180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215180#pullrequestreview-1310512024
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, and welcome!

I have a few things I'd like to note. Overall, these changes look good -- thank you!

1. Please rebase your commits, instead of creating merge commits. It helps us keep a clean history.
2. Can you squash the removal of the OpenSSL dependency so that it's never added in the first place?
3. What happened to 8f0384bb80a4cccdc0c0f32753a96ea408a839b1? Looks like it's gone, but I can't find where it was removed.

There's one or two other things I'd like to touch on, but I'd rather wait until after the commit history is cleaned up.

Thanks again!
