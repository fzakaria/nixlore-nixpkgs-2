From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpy: unbreak on python3.9
Date: Sun, 27 Dec 2020 17:17:38 +0000
Message-ID: <107653.c751493191@nixpkgs.nixlore.dev>
In-Reply-To: <107653@nixpkgs.nixlore.dev>
References: <107653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107653#issuecomment-751493191
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, it was the build of one of the upstream dependencies (paramz) that was looping on darwin. I appear to have fixed that now (although I don't understand what the cause was).
