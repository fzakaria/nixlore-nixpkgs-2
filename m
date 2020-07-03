From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages: don't recurseIntoAttrs
Date: Fri, 03 Jul 2020 20:13:34 +0000
Message-ID: <92099.c653667189@nixpkgs.nixlore.dev>
In-Reply-To: <92099@nixpkgs.nixlore.dev>
References: <92099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92099#issuecomment-653667189
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

overlay seems fine, but it is getting annoying that `disabled = !isPy3k` is becoming the new standard in python package additions.
