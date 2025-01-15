From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensmtpd's offline enqueuing not working due to permission issue
Date: Wed, 15 Jan 2025 10:00:53 +0000
Message-ID: <255691.c2592184993@nixpkgs.nixlore.dev>
In-Reply-To: <255691@nixpkgs.nixlore.dev>
References: <255691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255691#issuecomment-2592184993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would recommend to change the path of smtpctl to be under /run/wrappers and create a setuid wrapper for smtpctl.
