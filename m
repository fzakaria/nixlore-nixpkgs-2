From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimplugins: update.py supports GitHub Access tokens; add completion-nvim, completion-treesitter
Date: Sun, 12 Jul 2020 10:56:17 +0000
Message-ID: <91656.c657206041@nixpkgs.nixlore.dev>
In-Reply-To: <91656@nixpkgs.nixlore.dev>
References: <91656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91656#issuecomment-657206041
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still doesn't work for me. I have set up a `GITHUB_API_TOKEN` and some packages managed to be downloaded at first but then again Github doesn't seem to like the amount of requests.
```
<urlopen error [Errno 113] No route to host>, Retrying in 3 seconds...
<urlopen error [Errno 113] No route to host>, Retrying in 3 seconds...
<urlopen error [Errno 113] No route to host>, Retrying in 3 seconds...
<urlopen error [Errno 113] No route to host>, Retrying in 3 seconds...
<urlopen error [Errno 113] No route to host>, Retrying in 3 seconds...
<urlopen error [Errno 113] No route to host>, Retrying in 3 seconds...
<urlopen error [Errno 113] No route to host>, Retrying in 3 seconds...
```
