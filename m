From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disable wg-quick service at startup.
Date: Fri, 14 May 2021 00:18:49 +0000
Message-ID: <122910.c840911816@nixpkgs.nixlore.dev>
In-Reply-To: <122910@nixpkgs.nixlore.dev>
References: <122910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122910#issuecomment-840911816
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without checking I think you need to force the override as lists are merged (union) by default. So: `wantedBy = lib.mkForce [ ];`
