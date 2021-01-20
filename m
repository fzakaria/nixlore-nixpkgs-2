From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add cgit sub-service
Date: Wed, 20 Jan 2021 15:23:46 +0000
Message-ID: <109915.c763706962@nixpkgs.nixlore.dev>
In-Reply-To: <109915@nixpkgs.nixlore.dev>
References: <109915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109915#issuecomment-763706962
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afix-space I've updated the Gist which should reflect the required changes.  For anything that needs to be ordered you can use the `include` directive to include a `cgitrc` from a file.  It also includes a NixOS test to ensure the functionality.  Let me know what you think.
