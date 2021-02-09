From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: support plugins
Date: Tue, 09 Feb 2021 23:17:42 +0000
Message-ID: <106901.c776309803@nixpkgs.nixlore.dev>
In-Reply-To: <106901@nixpkgs.nixlore.dev>
References: <106901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106901#issuecomment-776309803
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me, and is a cleaner version or something (private) we're using at my work. Can we add a trivial test that calls `helm plugin list` and greps the output or something?
