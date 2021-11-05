From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libredirect: fix on darwin
Date: Fri, 05 Nov 2021 18:48:43 +0000
Message-ID: <144653.c962134450@nixpkgs.nixlore.dev>
In-Reply-To: <144653@nixpkgs.nixlore.dev>
References: <144653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144653#issuecomment-962134450
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I should have been more clear, I meant the injection of the extra `DYLD_INSERT_LIBRARIES` in `rewriteSystemCall` being because of the darwin "security" feature.
