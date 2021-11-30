From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python/pythonNamespacesSetupHook: add to addtional files to remove
Date: Tue, 30 Nov 2021 06:49:46 +0000
Message-ID: <147941.c982336258@nixpkgs.nixlore.dev>
In-Reply-To: <147941@nixpkgs.nixlore.dev>
References: <147941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147941#issuecomment-982336258
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `pythonNamespacesSetupHook` is only included for python3, which guarentees that pep420 namespaces are available, I'm going to merge this so we can stabilize when python-unstable gets rebased
