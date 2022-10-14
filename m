From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper/setup-hook.sh: remove duplicate flags in NIX_CFLAGS_COMPILE
Date: Fri, 14 Oct 2022 08:24:26 +0000
Message-ID: <191724.c1278663536@nixpkgs.nixlore.dev>
In-Reply-To: <191724@nixpkgs.nixlore.dev>
References: <191724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191724#issuecomment-1278663536
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wild guess: echo is a built-in and fails on args that look like options? If so, try printf?
